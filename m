From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glib-networking: init
Date: Mon, 08 Apr 2019 19:25:57 +0000
Message-ID: <59185.rc273202318@nixpkgs.nixlore.dev>
In-Reply-To: <59185.patch.b0e9f85f4750@nixpkgs.nixlore.dev>
References: <59185@nixpkgs.nixlore.dev> <59185.patch.b0e9f85f4750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59185#discussion_r273202318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/glib-networking.nix b/nixos/modules/services/desktops/gnome3/glib-networking.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf config.services.gnome3.glib-networking.enable {
> +
> +    environment.systemPackages = [ pkgs.gnome3.glib-networking ];

Why is this necessary?
