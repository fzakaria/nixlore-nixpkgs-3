From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Misc fixes for armv6 bare metal cross
Date: Thu, 19 Mar 2020 12:28:32 +0000
Message-ID: <82882.rc394989001@nixpkgs.nixlore.dev>
In-Reply-To: <82882.rc394680183@nixpkgs.nixlore.dev>
References: <82882@nixpkgs.nixlore.dev> <82882.rc394680183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82882#discussion_r394989001
X-GitHub-Login: Mic92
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

alright
