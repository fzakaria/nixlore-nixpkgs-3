From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Thu, 10 Jan 2019 23:06:39 +0000
Message-ID: <53695.rc246954431@nixpkgs.nixlore.dev>
In-Reply-To: <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246954431
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -134,7 +164,17 @@ in {
>  
>      fonts.fonts = [ pkgs.dejavu_fonts pkgs.cantarell-fonts ];
>  
> -    services.xserver.displayManager.extraSessionFilePackages = [ pkgs.gnome3.gnome-session ];
> +    services.xserver.displayManager.extraSessionFilePackages = [ pkgs.gnome3.gnome-session ]
> +      ++ map
> +        (wm: pkgs.gnome3.gnome-flashback.mkSessionForWm {

This lambda is the same as `pkgs.gnome3.gnome-flashback.mkSessionForWm`, is not it?
