From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Tue, 20 Aug 2019 16:14:08 +0000
Message-ID: <66859.rc315780489@nixpkgs.nixlore.dev>
In-Reply-To: <66859.rc315661129@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.rc315661129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r315780489
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce4-14/default.nix b/pkgs/desktops/xfce4-14/default.nix
> @@ -110,4 +108,10 @@ makeScope newScope (self: with self; {
> [...]
>  
>    xfce4-windowck-plugin = callPackage ../xfce/panel-plugins/xfce4-windowck-plugin.nix { };
> +
> +
> +  ## ALIASES
> +
> +  # added 2019-08-18
> +  xfce4-mixer = throw "deprecated 2019-08-18: obsoleted by xfce4-pulseaudio-plugin";

I think the panel plugins are loaded from `/run/current-system/sw` so `nix-env` wouldn't have been supported.
