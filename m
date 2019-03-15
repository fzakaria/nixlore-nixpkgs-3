From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 15 Mar 2019 22:49:46 +0000
Message-ID: <57027.rc266168707@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc266162234@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc266162234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266168707
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -160,7 +160,10 @@ in {
>      # If gnome3 is installed, build vim for gtk3 too.
>      nixpkgs.config.vim.gui = "gtk3";
>  
> -    fonts.fonts = [ pkgs.dejavu_fonts pkgs.cantarell-fonts ];
> +    fonts.fonts = [
> +      pkgs.dejavu_fonts pkgs.cantarell-fonts
> +      pkgs.source-sans-pro # Default monospace font in 3.32

Ah, nice catch, will fix :)
