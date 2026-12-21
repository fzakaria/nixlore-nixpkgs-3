From: "anthonyokc" <anthonyokc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.pdftools: failed to build due to package poppler-data was not found in the pkg-config search path.
Date: Mon, 21 Dec 2026 17:41:27 +0000
Message-ID: <436677.c7921107807@nixpkgs.nixlore.dev>
In-Reply-To: <436677@nixpkgs.nixlore.dev>
References: <436677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436677#issuecomment-7921107807
X-GitHub-Login: anthonyokc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221174127.w3baR9aTeUceLA8uASpskpZDWteR-8nHjQri2Q5hkfw@z>

This still happens with pdftools 3.9.1 and poppler 26.09.0 on aarch64-darwin. Here is the cause, and a fix we tested on two of our machines.


### Error

An R project's shell on aarch64-darwin fails to build `rPackages.pdftools`:

```
Found pkg-config cflags and libs!
Package poppler-data was not found in the pkg-config search path.
Perhaps you should add the directory containing `poppler-data.pc'
to the PKG_CONFIG_PATH environment variable
No package 'poppler-data' found
ERROR: configuration failed for package 'pdftools'
```

### Cause

pdftools' `configure` (3.9.1, lines 84-91) copies poppler's encoding data into the package on macOS only, and it exits when `pkg-config` cannot find `poppler-data`:

```sh
# On CRAN macbuilder copy poppler-data manually (autobrew does this automatically)
if [ "$PKGCONFIG_LIBS" ] && [ `uname` = "Darwin" ]; then
  popplerdata=$(pkg-config --variable=poppler_datadir poppler-data) || exit 1
  mkdir -p inst/share
  cp -Rf "$popplerdata" inst/share/
  echo "Found poppler-data in $popplerdata"
  PKG_CFLAGS="$PKG_CFLAGS -DBUNDLE_POPPLER_DATA"
fi
```

In `pkgs/development/r-modules/default.nix`, pdftools gets `pkgs.poppler` in `packagesWithBuildInputs` and `pkgs.pkg-config` in `packagesWithNativeBuildInputs`, but not `pkgs.poppler_data`. So the derivations differ by platform like this:

| System | `buildInputs` of `r-pdftools-3.9.1` | Result |
|---|---|---|
| x86_64-linux | `poppler-glib-26.09.0` | builds; the Darwin branch of `configure` does not run |
| aarch64-darwin | `gettext-1.0`, `poppler-glib-26.09.0` | `configure` exits: no `poppler-data.pc` |

`poppler_data` ships `share/pkgconfig/poppler-data.pc`, and the `pkg-config` setup hook adds `share/pkgconfig` of every build input to `PKG_CONFIG_PATH`. So adding `poppler_data` to pdftools' build inputs on Darwin is enough.

### Proposed fix

In `pkgs/development/r-modules/default.nix`, in `packagesWithBuildInputs`:

```nix
    pdftools = [ pkgs.poppler ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.poppler_data ];
```

Until that lands, this overlay works around it:

```nix
final: prev: {
  rPackages = prev.rPackages.override {
    overrides = {
      pdftools = prev.rPackages.pdftools.overrideAttrs (old: {
        buildInputs =
          (old.buildInputs or [ ])
          ++ prev.lib.optionals prev.stdenv.hostPlatform.isDarwin [ prev.poppler_data ];
      });
    };
  };
}
```

### How it was checked

With the overlay above applied to nixpkgs `21fd35517584431ef06d4ea26e27885ee56e725c` (from the rstats-on-nix/nixpkgs fork; NixOS/nixpkgs master has the same pdftools entry):

- `nix eval` of the aarch64-darwin `rPackages.pdftools`: `buildInputs` are `gettext-1.0`, `poppler-glib-26.09.0`, and `poppler-data-0.4.12`, and `nativeBuildInputs` include `pkg-config-wrapper-0.29.2`.
- The x86_64-linux `rPackages.pdftools` derivation is unchanged (same `drvPath` as without the overlay).
- `pkg-config --variable=poppler_datadir poppler-data`, with `PKG_CONFIG_PATH` set to `poppler_data`'s `share/pkgconfig`, prints `…/poppler-data-0.4.12/share/poppler` (checked on x86_64-linux).
- On x86_64-linux, the overlaid pdftools builds, and `pdf_info()` and `pdf_text()` read a one-page PDF written by R's `pdf()` device.
- On aarch64-darwin, a build with the overlay built pdftools 3.9.1, and `pdftools::poppler_config()` reports poppler 26.09.0 with `has_pdf_data` TRUE, `can_render` TRUE, and `has_local_font_info` TRUE.

### Versions

- pdftools 3.9.1
- poppler 26.09.0 (poppler-glib), poppler_data 0.4.12
- R 4.6.1
- nixpkgs `21fd35517584431ef06d4ea26e27885ee56e725c` (rstats-on-nix/nixpkgs)
- System: aarch64-darwin (fails without the fix, builds with it); x86_64-linux (builds)
