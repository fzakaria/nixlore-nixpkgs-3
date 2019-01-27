From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Sun, 27 Jan 2019 00:34:11 +0000
Message-ID: <54627.rc251217402@nixpkgs.nixlore.dev>
In-Reply-To: <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r251217402
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, nlSupport    ? true,  libnl            ? null
> +, swaySupport  ? false, sway             ? null
> +}:
> +
> +assert traySupport -> libdbusmenu-gtk3 != null;
> +assert pulseSupport  -> libpulseaudio != null;
> +assert nlSupport -> libnl != null;
> +assert swaySupport -> sway != null;

There’s no need for this. You don’t need to provide default values for the package parameters.
