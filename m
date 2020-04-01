From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.4.2 -> 1.5.0, install desktop menu link to GUI
Date: Wed, 01 Apr 2020 12:51:59 +0000
Message-ID: <83974.rc401590091@nixpkgs.nixlore.dev>
In-Reply-To: <83974.patch.eb77379d87cf@nixpkgs.nixlore.dev>
References: <83974@nixpkgs.nixlore.dev> <83974.patch.eb77379d87cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83974#discussion_r401590091
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -429,12 +429,27 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    environment.systemPackages = lib.optional config.xdg.menus.enable

I believe makeDesktopItem runs some additionnal checks and thus should be used.
