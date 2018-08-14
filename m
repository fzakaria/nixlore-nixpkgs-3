From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding new package: Wavebox
Date: Tue, 14 Aug 2018 11:00:36 +0000
Message-ID: <45021.rc209910041@nixpkgs.nixlore.dev>
In-Reply-To: <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
References: <45021@nixpkgs.nixlore.dev> <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45021#discussion_r209910041
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  buildInputs = (with xorg; [
> +    libXi libXcursor libXdamage libXrandr libXcomposite libXext libXfixes
> +    libXrender libX11 libXtst libXScrnSaver
> +  ]) ++ [
> +    gtk2 gtk3 atk glib pango gdk_pixbuf cairo freetype fontconfig dbus
> +    gnome3.gconf nss nspr alsaLib cups expat stdenv.cc.cc
> +  ];
> +runtimeDependencies = [ udev.lib libnotify ];

The indentation is off here
