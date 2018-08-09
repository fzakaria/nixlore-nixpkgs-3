From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add gtk3 as propagatedBuildInput to vte
Date: Thu, 09 Aug 2018 13:53:29 +0000
Message-ID: <44803.rc208937180@nixpkgs.nixlore.dev>
In-Reply-To: <44803.rc208872407@nixpkgs.nixlore.dev>
References: <44803@nixpkgs.nixlore.dev> <44803.rc208872407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44803#discussion_r208937180
X-GitHub-Login: cdepillabout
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

I think that would make the comment somewhat misleading, since GTK appears to be required by both the `.gir` file and the `.pc` file.

Although I'm much more interested in getting this merged in than having the best comment.

What do you recommend is the best way forward?

1.  Leave it like it is (no comment as implemented in commit 5241c5a)
2.  Add a comment explaining that the `.pc` file requires all three libraries (gtk, gnutls, and pcre2)
3.  Add a comment explaining that the `.pc` file requires all three libraries, and the `.gir` file requires just gtk.
