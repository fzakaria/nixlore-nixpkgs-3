From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Thu, 27 Dec 2018 18:49:38 +0000
Message-ID: <52852.rc244207111@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244207111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -120,9 +120,9 @@ in {
>        allowedUDPPorts = [ 21027 ];
>      };
>  
> -    systemd.packages = [ pkgs.syncthing ];
> +    systemd.packages = [ pkgs.syncthing.out pkgs.syncthing.bin ];

Looked it up, `systemd.packages` (as I thought) only uses `$out/etc/systemd` of the packages, it only adds systemd units defined in them:

https://github.com/NixOS/nixpkgs/blob/830599debecac99f0215029c922879af84be386e/nixos/modules/system/boot/systemd-lib.nix#L150-L152

So there won't be any problems with removing that (and `pkgs.syncthing.out = pkgs.syncthing`)
