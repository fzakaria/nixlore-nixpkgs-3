From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM 4.0 rc2
Date: Sun, 19 Feb 2017 09:21:24 +0000
Message-ID: <22970.rc101912502@nixpkgs.nixlore.dev>
In-Reply-To: <22970.patch.753058baef59@nixpkgs.nixlore.dev>
References: <22970@nixpkgs.nixlore.dev> <22970.patch.753058baef59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22970#discussion_r101912502
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4.0/libc++/default.nix b/pkgs/development/compilers/llvm/4.0/libc++/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  preConfigure = ''
> +    # Get headers from the cxxabi source so we can see private headers not installed by the cxxabi package
> +    cmakeFlagsArray=($cmakeFlagsArray -DLIBCXX_CXX_ABI_INCLUDE_PATHS="$LIBCXXABI_INCLUDE_DIR")
> +  '';
> +
> +  patches = lib.optional stdenv.isDarwin ./darwin.patch;

this patch doesn't apply
