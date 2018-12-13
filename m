From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 7: Allow for specifying an arbitrary list of backends to build
Date: Thu, 13 Dec 2018 18:32:50 +0000
Message-ID: <51930.rc241513724@nixpkgs.nixlore.dev>
In-Reply-To: <51930.rc241366919@nixpkgs.nixlore.dev>
References: <51930@nixpkgs.nixlore.dev> <51930.rc241366919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51930#discussion_r241513724
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
> @@ -13,7 +13,8 @@
>  , debugVersion ? false
>  , enableManpages ? false
>  , enableSharedLibraries ? true
> -, enableWasm ? true
> +, targets ? [ stdenv.hostPlatform stdenv.targetPlatform ]
> +, enableWasm ? true # TODO fold this into `targets` somehow

Eh I'm fine with how it is now. If anything, this TODO is really for later LLVMs when WASM becomes a stable backend.
