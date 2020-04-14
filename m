From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 20:38:45 +0000
Message-ID: <85189.rc408420458@nixpkgs.nixlore.dev>
In-Reply-To: <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r408420458
X-GitHub-Login: LnL7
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

Why does this end up in CFLAGS instead of CXXFLAGS?
