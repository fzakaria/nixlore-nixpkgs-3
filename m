From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Tue, 16 Jul 2019 21:40:51 +0000
Message-ID: <64552.rc304132446@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r304132446
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2292,6 +2292,9 @@ in {
>  
>    odfpy = callPackage ../development/python-modules/odfpy { };
>  
> +  openrazer = callPackage ../development/python-modules/openrazer/pylib.nix { };
> +  openrazer-daemon = callPackage ../development/python-modules/openrazer/daemon.nix { };

Since this is both a python package and an application, you can make an alias `openrazer-daemon = python3.pkgs.openrazer-daemon` in `all-packages.nix` (and then use the alias in the NixOS module).
