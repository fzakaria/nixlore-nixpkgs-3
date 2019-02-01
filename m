From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: add git to service path
Date: Fri, 01 Feb 2019 20:42:44 +0000
Message-ID: <55042.rc253193162@nixpkgs.nixlore.dev>
In-Reply-To: <55042.patch.d788874bdb3d@nixpkgs.nixlore.dev>
References: <55042@nixpkgs.nixlore.dev> <55042.patch.d788874bdb3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55042#discussion_r253193162
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -78,7 +78,7 @@ let cfg = config.system.autoUpgrade; in
>            HOME = "/root";
>          } // config.networking.proxy.envVars;
>  
> -      path = [ pkgs.gnutar pkgs.xz.bin config.nix.package.out ];
> +      path = [ pkgs.gnutar pkgs.xz.bin pkgs.git config.nix.package.out ];

How about `gitMinimal` instead, it's about 25% smaller and it should be enough for this
