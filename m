From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add gtk3 as propagatedBuildInput to vte
Date: Thu, 09 Aug 2018 13:48:50 +0000
Message-ID: <44803.rc208935531@nixpkgs.nixlore.dev>
In-Reply-To: <44803.rc208872407@nixpkgs.nixlore.dev>
References: <44803@nixpkgs.nixlore.dev> <44803.rc208872407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44803#discussion_r208935531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/vte/default.nix b/pkgs/desktops/gnome-3/core/vte/default.nix
> @@ -19,7 +19,12 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ gobjectIntrospection intltool pkgconfig vala gperf libxml2 ];
>    buildInputs = [ gnome3.glib gnome3.gtk3 ncurses ];
>  
> -  propagatedBuildInputs = [ gnutls pcre2 ];
> +  propagatedBuildInputs = [
> +    # Needed because Vte-2.91.gir depends on Gtk-3.0.gir

Yeah, they are required by the `.pc` file: 

```ShellSession
$ nix-shell -p gnome3.vte gnome3.gtk pkgconfig --run 'pkg-config --print-requires vte-2.91'
glib-2.0 >= 2.40.0
gobject-2.0
pango >= 1.22.0
gtk+-3.0 >= 3.8.0
gobject-2.0
gio-2.0
gio-unix-2.0
zlib
libpcre2-8 >= 10.21
gnutls >= 3.2.7
```

Please change the comment to `.pc` file like in `gtksourceview`.
