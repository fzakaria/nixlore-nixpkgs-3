From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Wed, 17 Apr 2019 04:33:00 +0000
Message-ID: <56555.rc276075740@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.9044f57d183d@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.9044f57d183d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276075740
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/compiler-rt.nix b/pkgs/development/compilers/llvm/8/compiler-rt.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>      "-DCOMPILER_RT_BUILD_LIBFUZZER=OFF"
>      "-DCOMPILER_RT_BUILD_PROFILE=OFF"
>      "-DCOMPILER_RT_BAREMETAL_BUILD=ON"
> +    #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
> +    "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
>      "-DCMAKE_SIZEOF_VOID_P=${toString (stdenv.hostPlatform.parsed.cpu.bits / 8)}"

@Ericson2314 It's possible this isn't needed anymore
