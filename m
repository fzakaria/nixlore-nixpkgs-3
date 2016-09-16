From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Fri, 16 Sep 2016 18:05:35 +0000
Message-ID: <16391.c247668059@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-247668059
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat

KOMA-Script [is broken](http://www.komascript.de/release3.20) in the version (3.20) currently on nixos-unstable, but the issue [was fixed in 3.21](https://tex.stackexchange.com/questions/313519/mactex-2016-compile-generates-errors) so it can be fixed by upgrading koma-script to 3.21 in Nixpkgs. I updated `fixedHashes.nix` and `pkgs.nix`, and tried rebuilding only to realize the package gets downloaded from `http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016/koma-script.tar.xz`, which is 3.20.
