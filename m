From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 03:09:26 +0000
Message-ID: <85189.rc407839811@nixpkgs.nixlore.dev>
In-Reply-To: <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407839811
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -267,6 +277,26 @@ stdenv.mkDerivation {
> [...]
> +    + ''
> +      ##
> +      ## General libc++ support
> +      ##
> +
> +    ''
> +    + optionalString isClang ''
> +      echo "-isystem $out/include/c++/v1" >> $out/nix-support/libcxx-cxxflags

why is this needed with `isystem ${libcxx}/include/c++/v1` below?
