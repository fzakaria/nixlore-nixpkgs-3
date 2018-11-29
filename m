From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/gcc ng
Date: Thu, 29 Nov 2018 00:22:41 +0000
Message-ID: <40637.rc237313172@nixpkgs.nixlore.dev>
In-Reply-To: <40637.patch.8961779c3f49@nixpkgs.nixlore.dev>
References: <40637@nixpkgs.nixlore.dev> <40637.patch.8961779c3f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40637#discussion_r237313172
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6092,7 +6092,7 @@ with pkgs;
>    gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
>  
>    gccFun = callPackage ../development/compilers/gcc/7;
> -  gcc = gcc7;
> +  gcc = gcc7-ng-msvcrt;

Isn't this setting *all* gcc to be `msvcrt`-based, thus breaking the package for non-windows?
