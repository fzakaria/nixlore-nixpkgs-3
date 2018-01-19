From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: switch to new active fork, cleanup, maintain
Date: Fri, 19 Jan 2018 20:11:00 +0000
Message-ID: <34021.rc162721138@nixpkgs.nixlore.dev>
In-Reply-To: <34021.patch.242ec8cba243@nixpkgs.nixlore.dev>
References: <34021@nixpkgs.nixlore.dev> <34021.patch.242ec8cba243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34021#discussion_r162721138
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -807,7 +807,7 @@ with pkgs;
>  
>    borgbackup = callPackage ../tools/backup/borg { };
>  
> -  boomerang = callPackage ../development/tools/boomerang { };
> +  boomerang = qt5.callPackage ../development/tools/boomerang { };

Please use `libsForQt5.callPackage`.
