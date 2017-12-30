From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 03:52:51 +0000
Message-ID: <26805.rc159116305@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.0f5c80463176@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.0f5c80463176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116305
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.5/default.nix b/pkgs/development/compilers/gcc/4.5/default.nix
> @@ -314,56 +321,9 @@ stdenv.mkDerivation ({
> [...]
> -    OBJDUMP_FOR_TARGET = "${targetPlatform.config}-objdump";
> -    RANLIB_FOR_TARGET = "${targetPlatform.config}-ranlib";
> -    SIZE_FOR_TARGET = "${targetPlatform.config}-size";
> -    STRINGS_FOR_TARGET = "${targetPlatform.config}-strings";
> -    STRIP_FOR_TARGET = "${targetPlatform.config}-strip";
> -    CC_FOR_TARGET = "${targetPlatform.config}-gcc";
> -    CXX_FOR_TARGET = "${targetPlatform.config}-g++";
> -

I'm very happy to see this go.
