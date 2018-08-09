From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add gtk3 as propagatedBuildInput to vte
Date: Thu, 09 Aug 2018 14:05:13 +0000
Message-ID: <44803.rc208941835@nixpkgs.nixlore.dev>
In-Reply-To: <44803.rc208872407@nixpkgs.nixlore.dev>
References: <44803@nixpkgs.nixlore.dev> <44803.rc208872407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44803#discussion_r208941835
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

I would choose the second variant. After all, the goal is to distinguish the dependencies required to use the package from those only used by the package and not required for the consumers to have – the second already tells that. The third would be also nice but I feel it does not add enough new information to justify the extra clutter.
