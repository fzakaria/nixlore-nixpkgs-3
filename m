From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Sat, 30 Apr 2022 17:07:35 +0000
Message-ID: <87909.c1114021212@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1114021212
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 $ git grep 'unset CC'
pkgs/applications/editors/neovim/neovide/default.nix:    unset CC CXX
pkgs/development/libraries/gdal/2.4.nix:      unset CC CXX
pkgs/development/libraries/science/math/p4est-sc/default.nix:    ${if mpiSupport then "unset CC" else ""}
pkgs/development/libraries/science/math/p4est/default.nix:    ${if mpiSupport then "unset CC" else ""}
pkgs/development/tools/build-managers/redo-apenwarr/default.nix:    unset CC CXX
```
we can probably just double checks those and then just call it a wrap!
