From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Mon, 22 Jun 2020 15:28:06 +0000
Message-ID: <85189.rc443643383@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc408418814@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc408418814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r443643383
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -115,7 +109,7 @@ stdenv.mkDerivation {
>      # Binutils, and Apple's "cctools"; "bintools" as an attempt to find an
>      # unused middle-ground name that evokes both.
>      inherit bintools;
> -    inherit libc nativeTools nativeLibc nativePrefix isGNU isClang default_cxx_stdlib_compile;
> +    inherit libc nativeTools nativeLibc nativePrefix isGNU isClang;

https://github.com/NixOS/nixpkgs/pull/91293 got rid of `cc.gcc` here.
