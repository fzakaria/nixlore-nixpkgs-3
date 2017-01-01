From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc++3.7: fix to use with clang 3.9
Date: Sun, 01 Jan 2017 11:39:09 +0000
Message-ID: <21541.rc94282838@nixpkgs.nixlore.dev>
In-Reply-To: <21541.patch.e9d60c5636a8@nixpkgs.nixlore.dev>
References: <21541@nixpkgs.nixlore.dev> <21541.patch.e9d60c5636a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21541#discussion_r94282838
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.7/libc++/default.nix b/pkgs/development/compilers/llvm/3.7/libc++/default.nix
> @@ -14,7 +14,10 @@ stdenv.mkDerivation rec {
>      cmakeFlagsArray=($cmakeFlagsArray -DLIBCXX_CXX_ABI_INCLUDE_PATHS="$NIX_BUILD_TOP/libcxxabi-${version}.src/include")
>    '';
>  
> -  patches = [ ./darwin.patch ];
> +  patches = [
> +    ./darwin.patch
> +    ./r242056.patch

Can you use fetchpatch for this. Is this also relevant for 3.8 and 3.9?
