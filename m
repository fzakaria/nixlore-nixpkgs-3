From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Mon, 12 Apr 2021 14:25:07 +0000
Message-ID: <68780.rc611676588@nixpkgs.nixlore.dev>
In-Reply-To: <68780.rc611257951@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev> <68780.rc611257951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#discussion_r611676588
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -27,8 +28,9 @@ in stdenv.mkDerivation rec {
>      "--without-openssl-version-check"
>    ];
>  
> -  buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
> -    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
> +  buildInputs = [ openssl gnutls gmp libxml2 p11-kit stoken zlib ]
> +    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC

you're saying that we should remove the darwin dependency ?
Note that I don't have the possibility to test under darwin...
