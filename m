From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Tue, 07 May 2019 17:48:52 +0000
Message-ID: <59846.rc281750037@nixpkgs.nixlore.dev>
In-Reply-To: <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev> <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#discussion_r281750037
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10167,7 +10167,10 @@ in
>  
>    fontconfig-ultimate = callPackage ../development/libraries/fontconfig-ultimate {};
>  
> -  folly = callPackage ../development/libraries/folly { };
> +  folly = callPackage ../development/libraries/folly {
> +    # Clang 5 miscompiles folly. Build with a newer compiler on Darwin.
> +    stdenv = if stdenv.isDarwin then llvmPackages_7.stdenv else stdenv;

Not needed anymore since ae1e940cc0c4767adba1ea8f4a25bda569be26c5 has just landed on master #60491
