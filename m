From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM: fix cross compilation (llvm_6 & llvm_7)
Date: Fri, 14 Dec 2018 11:40:23 +0000
Message-ID: <52031.rc241727473@nixpkgs.nixlore.dev>
In-Reply-To: <52031.patch.e84bd8db9f6e@nixpkgs.nixlore.dev>
References: <52031@nixpkgs.nixlore.dev> <52031.patch.e84bd8db9f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52031#discussion_r241727473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
> @@ -10,15 +10,17 @@
> [...]
>  , release_version
>  , zlib
> +, buildPackages
>  , debugVersion ? false
>  , enableManpages ? false
>  , enableSharedLibraries ? true
> -, targets ? [ stdenv.hostPlatform stdenv.targetPlatform ]
> -, enableWasm ? true # TODO fold this into `targets` somehow

I did not want to have this as an API, because it should be in `targets` once it leaves the experimental stage.
