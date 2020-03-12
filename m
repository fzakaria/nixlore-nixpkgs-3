From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fenics: Fix and update
Date: Thu, 12 Mar 2020 01:34:00 +0000
Message-ID: <82356.rc391358417@nixpkgs.nixlore.dev>
In-Reply-To: <82356.rc391353748@nixpkgs.nixlore.dev>
References: <82356@nixpkgs.nixlore.dev> <82356.rc391353748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82356#discussion_r391358417
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24272,12 +24272,7 @@ in
> [...]
>  
> -  fenics = callPackage ../development/libraries/science/math/fenics {
> -    inherit (python3Packages) numpy ply pytest python six sympy;
> -    pythonPackages = python3Packages;
> -    pythonBindings = true;
> -    docs = true;
> -  };
> +  fenics = python3Packages.fenics;

I was mainly doing this because there was already this top-level attribute. There isn't really any application that is provided. The main thing about fenics is the python library. I guess we remove that then?
