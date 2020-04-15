From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Wed, 15 Apr 2020 03:22:43 +0000
Message-ID: <85189.rc408558127@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc408420458@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc408420458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r408558127
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -33,15 +41,27 @@ NIX_@infixSalt@_CFLAGS_COMPILE="-B@out@/bin/ $NIX_@infixSalt@_CFLAGS_COMPILE"
> [...]
>  fi
> 
>  if [ -e @out@/nix-support/cc-cflags ]; then
>      NIX_@infixSalt@_CFLAGS_COMPILE="$(< @out@/nix-support/cc-cflags) $NIX_@infixSalt@_CFLAGS_COMPILE"
>  fi
> 
> +if [ -e @out@/nix-support/cc-cxxflags ]; then
> +    NIX_@infixSalt@_CFLAGS_COMPILE="$(< @out@/nix-support/cc-cxxflags) $NIX_@infixSalt@_CFLAGS_COMPILE"

Good point, though I am not sure that file is made by anything just yet. Historically we didn't have a `CXXFLAGS_COMPILE` and I am not sure whether I should be adding one in this, actually. Seems like the right thing to do but maybe later so we have 1 less moving part.

I originally thought we could do `CXXSTDLIB` -> `CXXFLAGS`, but that is not actually the case as we have that tricky logic around `-nostdinc`.
