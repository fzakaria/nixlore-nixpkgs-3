From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: split into common, flashback and 3
Date: Fri, 25 Jan 2019 16:51:53 +0000
Message-ID: <54415.rc251055225@nixpkgs.nixlore.dev>
In-Reply-To: <54415.patch.50d15e23cd33@nixpkgs.nixlore.dev>
References: <54415@nixpkgs.nixlore.dev> <54415.patch.50d15e23cd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54415#discussion_r251055225
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome-common.nix b/nixos/modules/services/x11/desktop-managers/gnome-common.nix
> @@ -0,0 +1,182 @@
> [...]
> +      enable = mkOption {
> +        default = false;
> +        internal = true;
> +        description = "Enable Gnome 3 desktop manager.";
> +      };
> +    };
> +
> +    services.xserver.desktopManager.gnome3 = {

I guess we can't easily put this under `services.xserver.desktopManager.gnome-common` since it could break existing configs :/
