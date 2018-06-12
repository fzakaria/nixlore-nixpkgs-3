From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Tue, 12 Jun 2018 21:00:57 +0000
Message-ID: <41900.rc194887599@nixpkgs.nixlore.dev>
In-Reply-To: <41900.rc194877677@nixpkgs.nixlore.dev>
References: <41900@nixpkgs.nixlore.dev> <41900.rc194877677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900#discussion_r194887599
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

Yeah I think it *should* be done anywhere that callPackage is being overriden like this.

/cc @Ericson2314
