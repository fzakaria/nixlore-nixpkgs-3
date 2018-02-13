From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 16:58:09 +0000
Message-ID: <34645.rc167930953@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.2d772d52ae92@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.2d772d52ae92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167930953
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -11,24 +11,37 @@ stdenv.mkDerivation rec {
> [...]
>      "--enable-targets=all" "--enable-64-bit-bfd"
>      "--enable-install-libbfd"
>      "--enable-shared"
>      "--with-system-zlib"
> +    "CC_FOR_BUILD=$(CC)"
>    ];
>  
> +  postInstall = stdenv.lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''

Try dropping this
