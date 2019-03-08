From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 08 Mar 2019 20:22:52 +0000
Message-ID: <57027.rc263917825@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc263894332@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc263894332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r263917825
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -40,6 +40,18 @@ in
> [...]
>  
> +    security.wrappers.gsd-backlight-helper.source = "${pkgs.gnome3.gnome-settings-daemon}/libexec/gsd-backlight-helper";
> +
> +    nixpkgs.overlays = [
> +      (self: super: {
> +        gnome3 = super.gnome3.overrideScope' (gself: gsuper: {
> +          gnome-settings-daemon = gsuper.gnome-settings-daemon.override {
> +            inherit (config.security) wrapperDir;

Outside of NixOS, they previously still needed to replicate polkit module for the backlight helper to work. And systemd module if they wanted to actually run g-s-d.
