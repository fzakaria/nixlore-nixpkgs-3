From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Sun, 19 Jan 2020 10:11:37 +0000
Message-ID: <77989.rc368281910@nixpkgs.nixlore.dev>
In-Reply-To: <77989.patch.668b3e7de49a@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev> <77989.patch.668b3e7de49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#discussion_r368281910
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -5,7 +5,7 @@ with haskellLib;
>  self: super: {
>  
>    # Suitable LLVM version.
> -  llvmPackages = pkgs.llvmPackages_39;
> +  llvmPackages = pkgs.llvmPackages;

This change is fine. The oldest LLVM version we actually need is `llvmPackages_5` for ghc-8.4.4.

ghc-8.2.2 is a binary downloaded from haskell.org that we use for bootstrapping our ghc-8.4.4 and 8.6.5 compilers. We don't need LLVM for that.
