From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [NOMERGE] llvm: fix cross-compilation, alternative approach
Date: Fri, 18 May 2018 10:09:46 +0000
Message-ID: <40711.rc189223367@nixpkgs.nixlore.dev>
In-Reply-To: <40711.patch.0e43e4f154f1@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev> <40711.patch.0e43e4f154f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711#discussion_r189223367
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
> @@ -110,10 +135,16 @@ in stdenv.mkDerivation (rec {
> [...]
> -  ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [
> +  ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform || stdenv.hostPlatform.isMusl) [
>      "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
>      "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
>      "-DTARGET_TRIPLE=${stdenv.targetPlatform.config}"
> +  ]
> +  ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "-DCMAKE_CROSSCOMPILING=ON" # inferred when setting CMAKE_SYSTEM_NAME, but is satisfying to do so explicitly

Shouldn't the cmake setup hook be setting this already? If not sounds like a bug.
