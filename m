From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 03:26:42 +0000
Message-ID: <85189.rc407844268@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc407843082@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc407843082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407844268
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupdate/default.nix b/pkgs/os-specific/linux/firmware/fwupdate/default.nix
> @@ -13,7 +20,11 @@ in stdenv.mkDerivation {
>      ./do-not-create-sharedstatedir.patch
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-I${gnu-efi}/include/efi -Wno-error=address-of-packed-member";
> +  NIX_CFLAGS_COMPILE = builtins.toString [

True, I did this for sake of the upcoming structured attrs.
