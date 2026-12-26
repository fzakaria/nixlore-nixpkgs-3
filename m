From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages: use prefixed pkg-config when cross-compiling
Date: Sat, 26 Dec 2026 20:19:38 +0000
Message-ID: <607270.rc5062613801@nixpkgs.nixlore.dev>
In-Reply-To: <607270.patch.b639cd6d6b21@nixpkgs.nixlore.dev>
References: <607270@nixpkgs.nixlore.dev> <607270.patch.b639cd6d6b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607270#discussion_r5062613801
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226201938.rZJCSmYRJknuWQbouRynuO9Ezju0NV75vYja4B8_5Jk@z>

> diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
> @@ -70,10 +71,10 @@ skawarePackages.buildPackage {
>        -Wall -Wpedantic \
>        -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
>        -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
> -      $(pkg-config --cflags libskarnet) \
> +      $(${stdenv.cc.targetPrefix}pkg-config --cflags libskarnet) \

Use the $PKG_CONFIG environment variable would probably be even better.
