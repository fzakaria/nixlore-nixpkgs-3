From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding new package: Wavebox
Date: Tue, 14 Aug 2018 13:53:58 +0000
Message-ID: <45021.rc209959687@nixpkgs.nixlore.dev>
In-Reply-To: <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
References: <45021@nixpkgs.nixlore.dev> <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45021#discussion_r209959687
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
> +  buildInputs = (with xorg; [
> +    libXi libXcursor libXdamage libXrandr libXcomposite libXext libXfixes
> +    libXrender libX11 libXtst libXScrnSaver
> +  ]) ++ [
> +    gtk2 gtk3 atk glib pango gdk_pixbuf cairo freetype fontconfig dbus
> +    gnome3.gconf nss nspr alsaLib cups expat stdenv.cc.cc

gconf is missing.
