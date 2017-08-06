From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl 1_1_0: fix build on aarch64
Date: Sun, 06 Aug 2017 14:44:46 +0000
Message-ID: <27979.rc131544676@nixpkgs.nixlore.dev>
In-Reply-To: <27979.patch.7b084f5ff332@nixpkgs.nixlore.dev>
References: <27979@nixpkgs.nixlore.dev> <27979.patch.7b084f5ff332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27979#discussion_r131544676
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -48,7 +48,8 @@ let
>      ] ++ stdenv.lib.optionals withCryptodev [
>        "-DHAVE_CRYPTODEV"
>        "-DUSE_CRYPTODEV_DIGESTS"
> -    ] ++ stdenv.lib.optional enableSSL2 "enable-ssl2";
> +    ] ++ stdenv.lib.optional enableSSL2 "enable-ssl2"
> +      ++ stdenv.lib.optional (!versionOlder version "1.1.0" && stdenv.isAarch64) "no-afalgeng";

`versionAtLeast` seems more straight forward
