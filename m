From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Sun, 24 Nov 2019 10:11:48 +0000
Message-ID: <71079.rc349914153@nixpkgs.nixlore.dev>
In-Reply-To: <71079.patch.193e2ed86ea1@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev> <71079.patch.193e2ed86ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r349914153
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,162 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkMerge [
> +
> +    (mkIf gtk2 {
> +      environment.systemPackages = [ pkgs.gtk2 ];

Why do we need gtk2 in systemPackages?
