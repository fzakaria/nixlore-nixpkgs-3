From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/gcc ng
Date: Thu, 29 Nov 2018 00:25:03 +0000
Message-ID: <40637.rc237313610@nixpkgs.nixlore.dev>
In-Reply-To: <40637.patch.8961779c3f49@nixpkgs.nixlore.dev>
References: <40637@nixpkgs.nixlore.dev> <40637.patch.8961779c3f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40637#discussion_r237313610
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11433,7 +11482,7 @@ with pkgs;
>  
>    rlog = callPackage ../development/libraries/rlog { };
>  
> -  rocksdb = callPackage ../development/libraries/rocksdb { jemalloc = jemalloc450; };
> +  rocksdb = callPackage ../development/libraries/rocksdb { stdenv = overrideCC stdenv gcc7-ng-msvcrt; jemalloc = jemalloc450; };

Same here, won't setting the compiler to `msvcrt` break the package on non-windows?
