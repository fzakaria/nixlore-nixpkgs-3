From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Mon, 25 Nov 2019 17:34:48 +0000
Message-ID: <71079.rc350324901@nixpkgs.nixlore.dev>
In-Reply-To: <71079.rc349914153@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev> <71079.rc349914153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r350324901
X-GitHub-Login: ghost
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

@worldofpeace Without this, there was an error "Unable to locate theme engine in module_path: "pixmap"" in the past when using e.g. lxappearance. I can't reproduce it, so will remove it for now.
