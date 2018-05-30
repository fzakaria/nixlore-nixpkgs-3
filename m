From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper: skip known-broken sanitizer cases
Date: Wed, 30 May 2018 21:46:23 +0000
Message-ID: <41284.rc191933368@nixpkgs.nixlore.dev>
In-Reply-To: <41284@nixpkgs.nixlore.dev>
References: <41284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41284#discussion_r191933368
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -90,7 +90,7 @@ stdenv.mkDerivation {
>      # Binutils, and Apple's "cctools"; "bintools" as an attempt to find an
>      # unused middle-ground name that evokes both.
>      inherit bintools;
> -    inherit libc nativeTools nativeLibc nativePrefix isGNU isClang default_cxx_stdlib_compile;
> +    inherit libc nativeTools nativeLibc nativePrefix isGNU isClang isLibCxx default_cxx_stdlib_compile;

What about introducing libcxx similar to libc we have now? I think we want to add that in the future anyway to get rid of the `default_cxx_stdlib_compile` hack.
