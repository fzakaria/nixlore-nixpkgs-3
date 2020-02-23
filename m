From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Sun, 23 Feb 2020 08:08:51 +0000
Message-ID: <80865.rc382975271@nixpkgs.nixlore.dev>
In-Reply-To: <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r382975271
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,160 @@
> [...]
> +          {
> +            name = "Adwaita";
> +            package = pkgs.gnome-themes-extra;
> +          };
> +        '';
> +        description = "The GTK+ theme to use.";
> +      };
> +    };

I see the most popular properties were added here for gtk settings, which is good.
But I believe this module should allow us to set any of the other properties in GtkSettings, rfc 42 style https://github.com/NixOS/rfcs/pull/42.
