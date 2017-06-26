From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:59:17 +0000
Message-ID: <26805.rc124077382@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124070936@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124070936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124077382
X-GitHub-Login: 0xABAB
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

OK, if this is documented somewhere that could sound like a good reason.
