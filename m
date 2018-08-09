From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add gtk3 as propagatedBuildInput to vte
Date: Thu, 09 Aug 2018 09:58:57 +0000
Message-ID: <44803.rc208872407@nixpkgs.nixlore.dev>
In-Reply-To: <44803.patch.05c0c3f05c8b@nixpkgs.nixlore.dev>
References: <44803@nixpkgs.nixlore.dev> <44803.patch.05c0c3f05c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44803#discussion_r208872407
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

I think it is required by `vte-2.91.pc`, not the gir (at least the gnutls).

On a side note, it is weird that pcre is used instead of the regexes from GLib but it does:
```ShellSession
$ rg '#include <pcre'
src/vtepcre2.h
21:#include <pcre2.h>
```
