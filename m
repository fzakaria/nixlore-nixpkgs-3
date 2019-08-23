From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: Fix missing icons while not in gnome
Date: Fri, 23 Aug 2019 20:49:41 +0000
Message-ID: <67369.rc317297111@nixpkgs.nixlore.dev>
In-Reply-To: <67369.rc317295926@nixpkgs.nixlore.dev>
References: <67369@nixpkgs.nixlore.dev> <67369.rc317295926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67369#discussion_r317297111
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sequeler/default.nix b/pkgs/applications/misc/sequeler/default.nix
> @@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ meson ninja pkgconfig pantheon.vala gettext wrapGAppsHook python3 desktop-file-utils ];
>  
> -  buildInputs = [ gtk3 glib pantheon.granite libgee sqlGda gtksourceview libxml2 libsecret libssh2 ];
> +  buildInputs = [ gtk3 gnome3.adwaita-icon-theme glib pantheon.granite libgee sqlGda gtksourceview libxml2 libsecret libssh2 ];

Hmm, I've not seen that thread. I've just done that on my local system.

I just noted that a change like this was done to the gparted package and that that package had working icons nowadays.
