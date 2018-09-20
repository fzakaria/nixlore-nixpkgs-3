From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs-1.44.4 fails to build under musl
Date: Thu, 20 Sep 2018 03:24:22 +0000
Message-ID: <46923.c423027839@nixpkgs.nixlore.dev>
In-Reply-To: <46923@nixpkgs.nixlore.dev>
References: <46923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46923#issuecomment-423027839
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `e2fsprogs-1.44.3` is unaffected. This expression builds:

```nix
let
  e2fsprogs-old = import (builtins.fetchurl {
    url = "https://raw.githubusercontent.com/NixOS/nixpkgs/2a5d7d7727a03bf852ea81ce5e2bded04211dedd/pkgs/tools/filesystems/e2fsprogs/default.nix";
    sha256 = "0aw4cs31wahky71cx5sxh26wr9qbmx6vvadhymw2ip55hkzd119p";
  });

  e2fsprogs-overlay = self: super: {
    e2fsprogs = e2fsprogs-old {
      inherit (self)
        stdenv
        buildPackages
        fetchurl
        pkgconfig
        libuuid
        gettext
        texinfo
        perl;
    };
  };

  nixpkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/18.09-beta.tar.gz";
    sha256 = "147xyn8brvkfgz1z3jbk13w00h6camnf6z0bz0r21g9pn1vv7sb0";
  }) {
    overlays = [
      e2fsprogs-overlay
    ];
  };
in
  nixpkgs.pkgsMusl.e2fsprogs
```
