From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: add package option
Date: Thu, 29 Aug 2019 18:27:51 +0000
Message-ID: <67702.rc319211849@nixpkgs.nixlore.dev>
In-Reply-To: <67702.patch.af1c07b6792a@nixpkgs.nixlore.dev>
References: <67702@nixpkgs.nixlore.dev> <67702.patch.af1c07b6792a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67702#discussion_r319211849
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -102,18 +110,18 @@ in {
> [...]
>      systemd.tmpfiles.rules = [
>        "d /var/lib/fwupd 0755 root root -"
>      ];
>    };
>  
>    meta = {
> -    maintainers = pkgs.fwupd.meta.maintainers;
> +    maintainers = cfg.package.meta.maintainers;

I think the `pkgs.fwupd` maintainers should only be here. I don't think maintainers of forks etc. automatically maintain this module, and the others don't.
