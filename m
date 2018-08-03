From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: allow dummy conf file to be overridden
Date: Fri, 03 Aug 2018 15:05:05 +0000
Message-ID: <44238.rc207574703@nixpkgs.nixlore.dev>
In-Reply-To: <44238.rc207391385@nixpkgs.nixlore.dev>
References: <44238@nixpkgs.nixlore.dev> <44238.rc207391385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44238#discussion_r207574703
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -214,12 +214,9 @@ in
> [...]
> -          { source =
> -              if cfg.enable then configFile
> -              else pkgs.writeText "smb-dummy.conf" "# Samba is disabled.";
> -            target = "samba/smb.conf";
> -          };
> +        environment.etc."samba/smb.conf".source =
> +          if cfg.enable then configFile
> +          else mkOptionDefault (pkgs.writeText "smb-dummy.conf" "# Samba is disabled.");

Are you sure? From their definition this doesn't make any sense: https://github.com/NixOS/nixpkgs/blob/fcb425427688c4849e8cbb32582d124b79b9bb44/lib/modules.nix#L496-L498
