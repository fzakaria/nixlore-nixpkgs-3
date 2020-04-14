From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 04:07:32 +0000
Message-ID: <85189.rc407854422@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc407839811@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc407839811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407854422
X-GitHub-Login: Ericson2314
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

Isn't the other `$out/include/c++/v1`? I don't know what this is about, to be honest.
