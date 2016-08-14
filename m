From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package setup hooks are not run in an overriden derivation for added buildInputs
Date: Sun, 14 Aug 2016 15:08:35 +0000
Message-ID: <17732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17732
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

E.g. when `glib` and `gsettings_desktop_schemas` are added to `buildInputs`, the `GSETTINGS_SCHEMAS_PATH` should be exported and visible in derivation’s build phases. Or when `perl` is added, `PERL5LIB` should be exported etc.

And this works. **However**, when these are added to `buildInputs` using `overrideDerivation`, these setup hooks seem to not be run, and their variables are not exported.
### Steps to reproduce

``` nix
let
  old = pkgs.stdenv.mkDerivation {
    name = "blah";
    unpackPhase = "echo dummy";
    buildInputs = with pkgs; [ perl ];
    installPhase = "touch $out ; export | grep -Ev 'installPhase=|preFixup=' | grep PERL5LIB";
  };
  new = pkgs.stdenv.lib.overrideDerivation old (oldAttrs: {
    buildInputs = with pkgs; [ glib gsettings_desktop_schemas ];
    preFixup = "export | grep -Ev 'installPhase=|preFixup=' | grep GSETTINGS_SCHEMAS_PATH";
  });
in new
```

Now, when building `new`, both `PERL5LIB` and `GSETTINGS_SCHEMAS_PATH` should be output (the first one twice).

The build fails, as `GSETTINGS_SCHEMAS_PATH` is not exported at all. Move `glib` and `gsettings_desktop_schemas` not `old`’s `buildInputs` and it is.
1. Output with `glib gsettings_desktop_schemas` **added to `old`’s `buildInputs`**:
   
   ```
   installing
   declare -x PERL5LIB="/nix/store/xlqafmhfnzwg0c77ns8m41k2vn1frqz3-perl-5.22.2/lib/perl5/site_perl"
   post-installation fixup
   declare -x GSETTINGS_SCHEMAS_PATH="/nix/store/mn24ynlx0ir0mjz54vq68kqa4prxkhr8-gsettings-desktop-schemas-3.20.0/share/gsettings-schemas/gsettings-desktop-schemas-3.20.0"
   ```
2. Output with `glib gsettings_desktop_schemas` **added to `new`’s `buildInputs`**:
   
   ```
   installing
   declare -x PERL5LIB="/nix/store/xlqafmhfnzwg0c77ns8m41k2vn1frqz3-perl-5.22.2/lib/perl5/site_perl"
   post-installation fixup
   builder for ‘/nix/store/l23244h76bn2ngz93zxbhn80631iq47c-blah.drv’ failed with exit code 1
   ```
## Technical details
- System: 16.09pre88185.52a875f (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre88185.52a875f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17732
