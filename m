From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Thu, 03 Dec 2026 03:51:46 +0000
Message-ID: <543183.rc4779672506@nixpkgs.nixlore.dev>
In-Reply-To: <543183.patch.c307e94bdda1@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev> <543183.patch.c307e94bdda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#discussion_r4779672506
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203035146.iNurnSRFJ0O62MZllTTaMNowwBsmNPdyURvD5YPHLOM@z>

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -522,6 +524,10 @@ stdenv.mkDerivation (
>          # multiple targets.
>          (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${libbfd.plugin-api-header}/include")
>        ]
> +      ++ optionals (zstd != null) [
> +        (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")

not a huge deal, but why force it on instead of letting it just use the default value of `ON`? i think you could replicate the same exact behavior you want by just dropping this entire conditional thing and just having an unconditional `(lib.cmakeBool "LLVM_USE_STATIC_ZSTD" stdenv.hostPlatform.isStatic)`. i've read through the upstream cmake, and it should be doing the autodetection and all automatically fwict.

actually, from what i can tell, you don't need any of this, not even `LLVM_USE_STATIC_ZSTD`. that too should be auto-detected from the cmake targets that `zstd` itself makes available on the platform. it should naturally also work for dependents of llvm, such as lld.

for example, we don't have any special handling for zlib, which uses the same sort of LLVM_ENABLE options: https://github.com/llvm/llvm-project/blob/d98efb6c2e056b9283645d0431c0a5956da9c8c6/llvm/docs/CMake.md?plain=1#L740-L744
