From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM 4.0 rc2
Date: Sun, 19 Feb 2017 19:31:23 +0000
Message-ID: <22970.rc101926473@nixpkgs.nixlore.dev>
In-Reply-To: <22970.rc101912502@nixpkgs.nixlore.dev>
References: <22970@nixpkgs.nixlore.dev> <22970.rc101912502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22970#discussion_r101926473
X-GitHub-Login: dtzWill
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

Pushed commit that tries the substituteInPlace approach, let me know if that works for you-- looking at [the 4.0 version of this file](https://github.com/llvm-mirror/libcxx/blob/release_40/lib/CMakeLists.txt#L131) I think this will accomplish what the patch did previously.

As a minor note: at least on Linux it seems the /usr/lib/libSystem path gets rewritten to /var/empty/libSystem which definitely seems wrong.  Or maybe it doesn't matter :).
