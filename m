From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Tue, 03 Mar 2020 06:50:29 +0000
Message-ID: <80865.rc386826709@nixpkgs.nixlore.dev>
In-Reply-To: <80865.rc382973552@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.rc382973552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r386826709
X-GitHub-Login: ghost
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

@worldofpeace @rnhmjoj So how should we call it?
