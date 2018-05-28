From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: gnome2 cleanup
Date: Mon, 28 May 2018 16:06:22 +0000
Message-ID: <41174.rc191239721@nixpkgs.nixlore.dev>
In-Reply-To: <41174.patch.881cb2613986@nixpkgs.nixlore.dev>
References: <41174@nixpkgs.nixlore.dev> <41174.patch.881cb2613986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41174#discussion_r191239721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>      libPath = stdenv.lib.makeLibraryPath [
>          libcxx systemd libpulseaudio
>          stdenv.cc.cc alsaLib atk cairo cups dbus expat fontconfig freetype
> -        gdk_pixbuf glib gnome2.GConf gtk2 libnotify libX11 libXcomposite
> +        gdk_pixbuf glib gnome3.gconf gnome3.gtk2 libnotify libX11 libXcomposite

Using gtk2 from gnome3 does not really help anything. It also probably should not be there.
