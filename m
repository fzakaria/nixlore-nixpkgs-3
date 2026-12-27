From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages: use PKG_CONFIG when cross-compiling
Date: Sun, 27 Dec 2026 05:17:38 +0000
Message-ID: <607270.rc5064640615@nixpkgs.nixlore.dev>
In-Reply-To: <607270.rc5062613801@nixpkgs.nixlore.dev>
References: <607270@nixpkgs.nixlore.dev> <607270.rc5062613801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607270#discussion_r5064640615
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227051738.D7I9GbLl-tf0olLxTlmN9CkWyoTtKPGVH_uAk0NjruI@z>

> diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
> @@ -70,10 +71,10 @@ skawarePackages.buildPackage {
>        -Wall -Wpedantic \
>        -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
>        -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
> -      $(pkg-config --cflags libskarnet) \
> +      $(${stdenv.cc.targetPrefix}pkg-config --cflags libskarnet) \

Updated `execline/default.nix` to use `$PKG_CONFIG` (and dropped the added `stdenv` argument).

Also switched `build-skaware-package.nix` to pass bare `--with-pkgconfig`, since upstream skaware `configure` scripts default it to `${PKG_CONFIG:-pkg-config}` (and `skalibs` ignores `--with-*`). Re-verified native `x86_64-linux`, `pkgsCross.musl64.pkgsStatic`, `pkgsCross.aarch64-multiplatform-musl.pkgsStatic`, and `pkgsCross.aarch64-multiplatform` builds.
