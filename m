From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 04:05:58 +0000
Message-ID: <85189.rc407854118@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc407840249@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc407840249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407854118
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -239,6 +231,24 @@ stdenv.mkDerivation {
> [...]
> +    ''
> +
> +    + optionalString (cc ? gcc && isClang && libcxx == null) ''
> +      ##
> +      ## GCC libs for non-GCC support
> +      ##
> +
> +      echo "-B${cc.gcc.cc}/lib/gcc/${targetPlatform.config}/${cc.gcc.version}" >> $out/nix-support/cc-cflags

I think it does as of recently.
