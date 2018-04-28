From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python{2,3}.pkgs.gobject3 with GTK3 - not found?
Date: Sat, 28 Apr 2018 12:03:16 +0000
Message-ID: <39637.c385169986@nixpkgs.nixlore.dev>
In-Reply-To: <39637@nixpkgs.nixlore.dev>
References: <39637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39637#issuecomment-385169986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/39637?

GObject bindings require some environments variables to be set (at least `GI_TYPELIB_PATH`). In normal case, `gobjectIntrospecion`’s setup hook would populate it, and then `wrapGAppsHook` would wrap the executable files. With python libraries, there is no executable to be wrapped, but in some cases the variables might get into the shell. I am not exactly sure about nix-shell semantics, but something like the following might work:
```nix
# matplotlib.nix
with import <nixpkgs> {};

let
  matplotlib = python3.pkgs.matplotlib.override { enableGtk3 = true; };
in stdenv.mkDerivation rec {
  name = "my-statistics-tools";

  buildInputs = [
    python
    matplotlib # probably needs to be separate for environment variables to propagate correctly
  ];

  shellHook = ''
    MPLBACKEND=GTK3Cairo exec python
  '';
}
```
It segfaults for me, though.
