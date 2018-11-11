From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: rename from docker_compose, python3 by default
Date: Sun, 11 Nov 2018 11:16:13 +0000
Message-ID: <50176.rc232483628@nixpkgs.nixlore.dev>
In-Reply-To: <50176.rc232479489@nixpkgs.nixlore.dev>
References: <50176@nixpkgs.nixlore.dev> <50176.rc232479489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50176#discussion_r232483628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2220,7 +2220,8 @@ in {
>  
>    pyfribidi = callPackage ../development/python-modules/pyfribidi { };
>  
> -  docker_compose = callPackage ../development/python-modules/docker_compose {};
> +  docker-compose = callPackage ../development/python-modules/docker_compose {};
> +  docker_compose = self.docker-compose; # legacy alias

I moved it out of python-packages.nix since it is not a library.
