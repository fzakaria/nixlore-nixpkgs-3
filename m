From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Mon, 12 Apr 2021 23:28:44 +0000
Message-ID: <68780.rc612017619@nixpkgs.nixlore.dev>
In-Reply-To: <68780.rc611257951@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev> <68780.rc611257951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#discussion_r612017619
X-GitHub-Login: SuperSandro2000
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

I mean like this https://github.com/NixOS/nixpkgs/blob/7248f89da2dab8bca3a9f4f11d0407d0c8e25e89/pkgs/top-level/all-packages.nix#L2899
