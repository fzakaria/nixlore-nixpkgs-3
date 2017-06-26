From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:39:16 +0000
Message-ID: <26805.rc124072520@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124070936@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124070936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124072520
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -319,17 +331,15 @@ let
> [...]
> -          nativeBuildInputs = nativeBuildInputs'
> -            ++ lib.optional
> -                (hostPlatform.isCygwin
> -                  || (crossConfig != null && lib.hasSuffix "mingw32" crossConfig))
> -                ../../build-support/setup-hooks/win-dll-link.sh
> -            ;
> -          propagatedNativeBuildInputs = propagatedNativeBuildInputs';
> +          preNativeBuildInputs = lib.elemAt dependencies' 0;

@0xABAB In some sense the names are more noise than the offsets: the sorts of dependencies are defined by the offsets, and whether they are propogated. We currently use -2 through 1, but in theory the entire space of integers is valid, though after a certain distance from 0 the distinctions collapse.
