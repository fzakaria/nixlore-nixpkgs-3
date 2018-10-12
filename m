From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Fri, 12 Oct 2018 14:58:58 +0000
Message-ID: <48270.rc224814691@nixpkgs.nixlore.dev>
In-Reply-To: <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev> <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#discussion_r224814691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Template based wallpaper/colorscheme generator and manager";
> +    longDescription = ''
> +     In short, wpgtk is a colorscheme/wallpaper manager with a template system attached which let's you create templates from any textfile and will replace keywords on it on the fly, allowing for great styling and theming possibilities.
> +
> +     wpgtk uses pywal as it's colorscheme generator, but builds upon it with a UI and other features, such as the abilty to mix and edit the colorschemes generated and save them with their respective wallpapers, having light and dark themes, hackable and fast GTK+ theme made specifically for wpgtk and custom keywords and values to replace in templates.
> +
> +     INFO: To work properly, this tool needs "programs.dconf.enabled = true" on nixos or dconf installed. A reboot may be required after installing dconf.

It should be `programs.dconf.enable`
