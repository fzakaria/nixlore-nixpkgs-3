From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc++3.7: fix to use with clang 3.9
Date: Sun, 01 Jan 2017 20:30:09 +0000
Message-ID: <21541.rc94288501@nixpkgs.nixlore.dev>
In-Reply-To: <21541.rc94282838@nixpkgs.nixlore.dev>
References: <21541@nixpkgs.nixlore.dev> <21541.rc94282838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21541#discussion_r94288501
X-GitHub-Login: veprbl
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

This is already fixed in 3.8. Fetchpatch didn't work for me, it complained about some filename. Also I had to manually edit paths in the original diff to change them from ```libcxx/trunk/...``` to ```a/...``` and ```b/...``` for compatibility with ```patch -p1```.
