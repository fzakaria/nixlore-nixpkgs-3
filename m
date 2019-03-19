From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Tue, 19 Mar 2019 22:34:41 +0000
Message-ID: <57611.rc267124687@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.655a29ff9ccf@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.655a29ff9ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267124687
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -70,11 +70,9 @@ let
> [...]
>  
> -  toolsForTarget =
> -    if hostPlatform == buildPlatform then
> -      [ targetPackages.stdenv.cc ] ++ stdenv.lib.optional useLLVM llvmPackages.llvm
> -    else assert targetPlatform == hostPlatform; # build != host == target
> -      [ stdenv.cc ] ++ stdenv.lib.optional useLLVM buildLlvmPackages.llvm;
> +  toolsForTarget = [
> +    pkgsBuildTarget.targetPackages.stdenv.cc

Why do you need targetPackages here?
