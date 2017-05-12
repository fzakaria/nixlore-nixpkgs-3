From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mypy: 0.501 -> 0.511
Date: Fri, 12 May 2017 05:32:06 +0000
Message-ID: <25715.rc116155379@nixpkgs.nixlore.dev>
In-Reply-To: <25715.patch.81513e36967b@nixpkgs.nixlore.dev>
References: <25715@nixpkgs.nixlore.dev> <25715.patch.81513e36967b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25715#discussion_r116155379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7144,7 +7144,7 @@ with pkgs;
>  
>    grabserial = callPackage ../development/tools/grabserial { };
>  
> -  mypy = callPackage ../development/tools/mypy { };
> +  mypy = python3Packages.callPackage ../development/tools/mypy { };

This seems to be incorrect. `mypy` is an application, is therefore not in `python-packages.nix` or `python-modules` and thus should only be called directly from `all-packages.nix`.
