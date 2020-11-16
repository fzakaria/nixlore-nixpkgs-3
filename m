From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Mon, 16 Nov 2020 19:15:04 +0000
Message-ID: <84158.rc524511232@nixpkgs.nixlore.dev>
In-Reply-To: <84158.patch.173696f216fa@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.patch.173696f216fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r524511232
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -16,14 +16,15 @@ let
> [...]
> +    paths = [ (lowPrio plymouth) ] ++ cfg.themePackages;
>    };
>  
> -  configFile = pkgs.writeText "plymouthd.conf" ''
> +  configFile = writeText "plymouthd.conf" ''
>      [Daemon]
>      ShowDelay=0
> +    DeviceTimeout=8

Should there be a way to make this configurable?
