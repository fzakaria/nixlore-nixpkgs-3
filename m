From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: move from python-module to application
Date: Fri, 28 Feb 2020 08:55:33 +0000
Message-ID: <81192.rc385574822@nixpkgs.nixlore.dev>
In-Reply-To: <81192.patch.68b77792b072@nixpkgs.nixlore.dev>
References: <81192@nixpkgs.nixlore.dev> <81192.patch.68b77792b072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81192#discussion_r385574822
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3706,8 +3706,6 @@ in {
>  
>    git-sweep = callPackage ../development/python-modules/git-sweep { };
>  
> -  glances = callPackage ../development/python-modules/glances { };

Since the move will cause errors on existing setups I think it would be nice to add a `throw` statement here and explain that the package was moved to the top-level and is now available as `glances`.
