From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Sun, 23 Feb 2020 08:12:03 +0000
Message-ID: <80865.rc382976636@nixpkgs.nixlore.dev>
In-Reply-To: <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r382976636
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,160 @@
> [...]
> +  config = mkMerge [
> +
> +    (mkIf gtk2 {
> +      environment.etc."xdg/gtk-2.0/gtkrc".text =
> +        concatStringsSep "\n" (
> +          mapAttrsToList toGtk2File settings
> +        );
> +    })

uhhn, this might be problematic if we allow to set any other properties. Because any other `gtk.settings.*` will likely be for gtk3, and they don't have all the same properties.
