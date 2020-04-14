From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 03:12:49 +0000
Message-ID: <85189.rc407840675@nixpkgs.nixlore.dev>
In-Reply-To: <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407840675
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -115,7 +109,7 @@ stdenv.mkDerivation {
>      # Binutils, and Apple's "cctools"; "bintools" as an attempt to find an
>      # unused middle-ground name that evokes both.
>      inherit bintools;
> -    inherit libc nativeTools nativeLibc nativePrefix isGNU isClang default_cxx_stdlib_compile;

This may be used outside by wrappers outside of nixpkgs. might be worth keeping, but just as meta-information.
