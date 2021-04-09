From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Fri, 09 Apr 2021 00:27:20 +0000
Message-ID: <68780.rc610230519@nixpkgs.nixlore.dev>
In-Reply-To: <68780.patch.8229967cdca2@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev> <68780.patch.8229967cdca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#discussion_r610230519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -27,9 +28,10 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
> -    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
> -  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl gnutls gmp libxml2 p11-kit stoken zlib ]
> +    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC
> +    ++ lib.optional (openssl != null) libp11;
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
