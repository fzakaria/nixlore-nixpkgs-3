From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Fri, 11 Jan 2019 10:38:33 +0000
Message-ID: <53695.rc247070806@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc246954431@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc246954431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r247070806
X-GitHub-Login: chpatrick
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

I think it's OK this way, I wouldn't want to make it less typesafe to save a few lines. :)
