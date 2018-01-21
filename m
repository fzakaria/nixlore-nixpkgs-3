From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: switch to new active fork, cleanup, maintain
Date: Sun, 21 Jan 2018 21:37:47 +0000
Message-ID: <34021.rc162826460@nixpkgs.nixlore.dev>
In-Reply-To: <34021.rc162721138@nixpkgs.nixlore.dev>
References: <34021@nixpkgs.nixlore.dev> <34021.rc162721138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34021#discussion_r162826460
X-GitHub-Login: dtzWill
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

I somehow got it into my head that qt5.callPackage was no preferred over libsForQt5; I'm not sure where this came from, and will of course fix it :).
