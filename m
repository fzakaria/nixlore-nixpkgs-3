From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Mon, 24 Feb 2020 09:43:19 +0000
Message-ID: <80865.rc383160943@nixpkgs.nixlore.dev>
In-Reply-To: <80865.rc382973552@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.rc382973552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r383160943
X-GitHub-Login: rnhmjoj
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

I didn't know about `gtk.iconCache`: I agree it conflicts with this modules but calling it `gtk.settings` make it looks like a https://github.com/NixOS/rfcs/pull/42 type of option, which is not
