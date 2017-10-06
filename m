From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Safer defaults for immutable znc config
Date: Fri, 06 Oct 2017 20:28:06 +0000
Message-ID: <30155.rc143287583@nixpkgs.nixlore.dev>
In-Reply-To: <30155.patch.5cac8924e780@nixpkgs.nixlore.dev>
References: <30155@nixpkgs.nixlore.dev> <30155.patch.5cac8924e780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30155#discussion_r143287583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
> @@ -379,7 +379,8 @@ in
>          # If mutable, regenerate conf file every time.
>          ${optionalString (!cfg.mutable) ''
>            ${pkgs.coreutils}/bin/echo "znc is set to be system-managed. Now deleting old znc.conf file to be regenerated."
> -          ${pkgs.coreutils}/bin/rm -f ${cfg.dataDir}/configs/znc.conf
> +          ${pkgs.coreutils}/bin/echo "You can still recover you old config from '${cfg.dataDir}/configs/znc.conf.bak'."
> +          ${pkgs.coreutils}/bin/mv ${cfg.dataDir}/configs/znc.conf{,.bak}

I would only move it, if it is not a symlink to the nix store. Otherwise a second restart will overwrite you existing configuration. This also avoids moving if no mutable configuration has ever existed.
