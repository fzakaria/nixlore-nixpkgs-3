From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libstdc++: add setup-hook
Date: Mon, 04 Sep 2017 20:32:17 +0000
Message-ID: <28998.rc136868348@nixpkgs.nixlore.dev>
In-Reply-To: <28998.patch.907222098acb@nixpkgs.nixlore.dev>
References: <28998@nixpkgs.nixlore.dev> <28998.patch.907222098acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28998#discussion_r136868348
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/default.nix b/pkgs/development/compilers/llvm/4/default.nix
> @@ -46,7 +50,12 @@ let
> [...]
>      };
>  
> -    stdenv = overrideCC stdenv self.clang;
> +    stdenv = stdenv.override (drv: {
> +      allowedRequisites = null;
> +      cc = self.clang;
> +      # Use the gcc libstdc++ when targeting linux.
> +      extraBuildInputs = if targetPlatform.isLinux then [ libstdcxxHook ] else drv.extraBuildInputs;

perhaps this should be `stdenv.cc.isGNU`?
