From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Sun, 23 Feb 2020 07:54:16 +0000
Message-ID: <80865.rc382973552@nixpkgs.nixlore.dev>
In-Reply-To: <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r382973552
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  optionalPackage = opt:
> +    optional (opt != null && opt.package != null) opt.package;
> +in
> +{
> +  options = {
> +    gtk = {
> +      enable = mkEnableOption "Gtk theming configuration";

I'm not sure about the namespace here when there's `gtk.iconCache`.

I feel like this module is all about https://developer.gnome.org/gtk3/stable/GtkSettings.html.
So I think we should do:
* `nixos/modules/config/gtk/settings.nix`
* `gtk.settings.enable` `gtk.settings.theme = {...`

cc @jtojnar
