From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Sat, 17 Aug 2019 14:40:28 +0000
Message-ID: <34645.rc314949260@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.4aca016313e0@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.4aca016313e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r314949260
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -20,9 +20,19 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "1gydwlklvci30f5dpp5ccw2p2qpph5y41r55wx9idamjlq66fbb3";
> +  }) ];
> +
>    configureFlags =
>      [ "--enable-cplusplus" ]
> -    ++ lib.optional enableLargeConfig "--enable-large-config";
> +    ++ lib.optional enableLargeConfig "--enable-large-config"
> +    ++ lib.optional (stdenv.hostPlatform.libc == "musl") "--disable-static";

@dtzWill @matthewbauer Why was this needed?

Doesn't the true-by-default `dontDisableStatic` do this already?

I'm trying to purge hardcoded `--disable-static` flags everywhere, and this one left me unsure.
