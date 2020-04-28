From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Tue, 28 Apr 2020 11:18:33 +0000
Message-ID: <85603.rc416532664@nixpkgs.nixlore.dev>
In-Reply-To: <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r416532664
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -12,7 +25,17 @@ else if stdenv.isAarch64 then
> [...]
>  
> -edk2 = stdenv.mkDerivation {
> +buildStdenv = if stdenv.isDarwin then
> +  overrideCC clangStdenv [ clang_9 llvmPackages_9.llvm llvmPackages_9.lld ]
> +else
> +  stdenv;
> +
> +buildType = if stdenv.isDarwin then

```suggestion
buildType = if stdenv.cc.isClang then
```
