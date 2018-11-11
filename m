From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: rename from docker_compose, python3 by default
Date: Sun, 11 Nov 2018 09:03:47 +0000
Message-ID: <50176.rc232479489@nixpkgs.nixlore.dev>
In-Reply-To: <50176.patch.7a86bc32cb6c@nixpkgs.nixlore.dev>
References: <50176@nixpkgs.nixlore.dev> <50176.patch.7a86bc32cb6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50176#discussion_r232479489
X-GitHub-Login: FRidh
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

Please don't add aliases. They only make it more confusing when overriding stuff. Because users eventually will have to update their expressions, and because an alias like this doesn't cause any notification of it, I don't see the point of it.
