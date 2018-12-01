From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: 2.0.0 -> 2.0.1
Date: Sat, 01 Dec 2018 22:47:36 +0000
Message-ID: <51269.rc238079042@nixpkgs.nixlore.dev>
In-Reply-To: <51269@nixpkgs.nixlore.dev>
References: <51269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51269#discussion_r238079042
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8807,7 +8807,7 @@ with pkgs;
>  
>    peg = callPackage ../development/tools/parsing/peg { };
>  
> -  pgcli = callPackage ../development/tools/database/pgcli {};
> +  pgcli = callPackage ../development/tools/database/pgcli { pythonPackages = python3Packages; };

Please just use `python3Packages` within the derivation.

We'd like it to always appear that `python` proper is always python2.
