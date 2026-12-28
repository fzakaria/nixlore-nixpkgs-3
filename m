From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alive2: fix build and enable checks
Date: Mon, 28 Dec 2026 07:26:43 +0000
Message-ID: <608292.rc5071372707@nixpkgs.nixlore.dev>
In-Reply-To: <608292.patch.3c967d61122d@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev> <608292.patch.3c967d61122d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292#discussion_r5071372707
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228072643.d63wIFiD1_VFmJ7Ne_WIhvwC0cF90lejYs4kLj73Vlg@z>

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -42,24 +55,40 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
>      ALIVE2_HOME = "$PWD";
> -    LLVM2_HOME = "${llvm}";
> +    LLVM2_HOME = "${llvmPackages.llvm}";
>      LLVM2_BUILD = "$LLVM2_HOME/build";
>    };
>  
> +  preConfigure = ''
> +    cmakeFlagsArray+=("-DTEST_NTHREADS=$NIX_BUILD_CORES")

**non-blocking:** we can do this since `__structuredAttrs` is enabled:

```suggestion
    appendToVar cmakeFlags "-DTEST_NTHREADS=$NIX_BUILD_CORES"
```
