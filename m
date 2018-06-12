From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Tue, 12 Jun 2018 20:29:26 +0000
Message-ID: <41900.rc194878037@nixpkgs.nixlore.dev>
In-Reply-To: <41900.rc194877677@nixpkgs.nixlore.dev>
References: <41900@nixpkgs.nixlore.dev> <41900.rc194877677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900#discussion_r194878037
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/default.nix b/pkgs/development/compilers/llvm/3.9/default.nix
> @@ -54,7 +55,7 @@ let
>  
>      libcxx = callPackage ./libc++ {};
>  
> -    libcxxabi = callPackage ./libc++abi.nix {};
> +    libcxxabi = callPackage ./libc++abi.nix { cmake = buildPackages.cmake; };

Actually it wouldn't hurt. I think this is the only place where it's used in cross bootstrapping though.
