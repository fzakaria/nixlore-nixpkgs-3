From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript is a little hard to use
Date: Sun, 02 Jun 2019 06:57:20 +0000
Message-ID: <61935.c498005122@nixpkgs.nixlore.dev>
In-Reply-To: <61935@nixpkgs.nixlore.dev>
References: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935#issuecomment-498005122
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably safe to say that we should stringify all `updateScript` paths when converting to JSON; I can't imagine any scenario where we'd actually want the update script to be copied into the Nix store, given that we're invoking it immediately (if we're invoking it at all) and so long-term storage or consistency is unnecessary.

https://github.com/NixOS/nixpkgs/pull/62478

> On another note, I realized today that `maintainers/scripts/update.nix` doesn't provide overlays when it imports the nixpkgs root, meaning this script will go ahead and try to invoke any `updateScript` attributes defined in overlays. This isn't objectively a bad thing, but I'm inclined to say that the nixpkgs maintainer update script shouldn't be touching overlays.

Yeah, it was designed before the advent of overlays. I can reproduce it by creating `over/default.nix`

```nix
self: super: {
  pkmbr = with super; stdenv.mkDerivation rec {
    version = "3.32.1";
    pname = "pkmbr";

    src = fetchurl {
      url = "mirror://gnome/sources/libdazzle/${stdenv.lib.versions.majorMinor version}/libdazzle-${version}.tar.xz";
      sha256 = "0wprqgn480r31pcgmpyk9l6cfvlczfcx10fpqaq9pbn3vjgs3393";
    };

    passthru = {
      updateScript = gnome3.updateScript {
        packageName = "libdazzle";
        attrPath = pname;
      };
    };
  };

}
```

and then running `env NIX_PATH="$NIX_PATH:nixpkgs-overlays=$PWD/over" nix-shell maintainers/scripts/update.nix --argstr path pkmbr`
