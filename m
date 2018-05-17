From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross compiling for v4, v5, v6.
Date: Thu, 17 May 2018 01:22:44 +0000
Message-ID: <40604.rc188816706@nixpkgs.nixlore.dev>
In-Reply-To: <40604.patch.34941e987a59@nixpkgs.nixlore.dev>
References: <40604@nixpkgs.nixlore.dev> <40604.patch.34941e987a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40604#discussion_r188816706
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
> @@ -115,6 +118,10 @@ in stdenv.mkDerivation (rec {
>      "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
>      "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
>      "-DTARGET_TRIPLE=${stdenv.targetPlatform.config}"
> +  ]
> +  ++ stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "-DCMAKE_CROSSCOMPILING=True"
> +    "-DLLVM_TABLEGEN=${hostLLVM}/bin/llvm-tblgen"

Hmm this is the way forward given how we use cmake for cross--which unfortunately is "wrong" and means we aren't taken advantage of any of LLVM / cmake's infrastructure for these things.

More outside review ....
