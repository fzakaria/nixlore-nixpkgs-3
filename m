From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Misc fixes for armv6 bare metal cross
Date: Wed, 18 Mar 2020 22:47:38 +0000
Message-ID: <82882.rc394682701@nixpkgs.nixlore.dev>
In-Reply-To: <82882.rc394680183@nixpkgs.nixlore.dev>
References: <82882@nixpkgs.nixlore.dev> <82882.rc394680183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82882#discussion_r394682701
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/9/compiler-rt.nix b/pkgs/development/compilers/llvm/9/compiler-rt.nix
> @@ -11,27 +20,26 @@ stdenv.mkDerivation rec {
> [...]
>      "-DCOMPILER_RT_BUILD_XRAY=OFF"
>      "-DCOMPILER_RT_BUILD_LIBFUZZER=OFF"
>      "-DCOMPILER_RT_BUILD_PROFILE=OFF"
> +  ] ++ stdenv.lib.optionals (useLLVM || bareMetal) [
> +    "-DCMAKE_C_COMPILER_WORKS=ON"
> +    "-DCMAKE_CXX_COMPILER_WORKS=ON"
>      "-DCOMPILER_RT_BAREMETAL_BUILD=ON"
> +    "-DCMAKE_SIZEOF_VOID_P=${toString (stdenv.hostPlatform.parsed.cpu.bits / 8)}"

This commit is based on the last common answer of 20.03 of master. Mind if I do it after?
