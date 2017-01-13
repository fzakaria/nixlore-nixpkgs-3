From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 03:38:56 +0000
Message-ID: <21388.rc95933054@nixpkgs.nixlore.dev>
In-Reply-To: <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev> <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#discussion_r95933054
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4701,13 +4701,19 @@ in
> [...]
>  
>    gccCrossStageFinal = wrapGCCCross {
> -    gcc = forceNativeDrv (gcc.cc.override {
> +    gcc = forceNativeDrv (callPackage ../development/compilers/gcc/5 {
>        cross = crossSystem;
>        crossStageStatic = false;
> +      noSysDirs = true;
> +      isl = isl_0_14;

Ok for now, but we should figure out why this can't be the default so this and the Linux stdenv don't need to special case.
