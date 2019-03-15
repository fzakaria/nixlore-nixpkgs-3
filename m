From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 15 Mar 2019 22:13:12 +0000
Message-ID: <57027.rc266162234@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.c99a666aac8f@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.c99a666aac8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266162234
X-GitHub-Login: dtzWill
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

I think this needs to include `source-code-pro`-- which thankfully is, AFAICT, what's actually used for monospace (not somehow the sans variant? haha). Quick search on their gitlab turns up this:
https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/merge_requests/17/diffs#65231a5ac1ed586909f5137f1e9bdfe879aaa67b_160_159

(bit more info/background is on this issue: https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/issues/2 )

On my way to that page I noticed they are really highlighting "Source Sans" on their design policy page:
https://wiki.gnome.org/Engagement/BrandGuidelines

So I'd suggest pulling in both of them and possibly any other variants as well (?).
In a way I'm actually relieved, was worried some dark stuff was going to be in my debugging future re:"why does my terminal think a font with 'Sans' in the name is monospace?!" haha.
