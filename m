From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add gtk3 as propagatedBuildInput to vte
Date: Thu, 09 Aug 2018 13:42:43 +0000
Message-ID: <44803.rc208933193@nixpkgs.nixlore.dev>
In-Reply-To: <44803.rc208872407@nixpkgs.nixlore.dev>
References: <44803@nixpkgs.nixlore.dev> <44803.rc208872407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44803#discussion_r208933193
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

Hi @jtojnar, thanks for reviewing this.

The comment "Needed because Vte-2.91.gir depends on Gtk-3.0.gir" might be a little misleading.  I only meant it to apply to the `gnome3.gtk` dependency.

Since the comment is a little misleading, I will take it out.

> I think it is required by vte-2.91.pc, not the gir.

The `Vte-2.91.gir` file is importing the GDK and GTK gir files, as explained [here](https://github.com/haskell-gi/haskell-gi/issues/183#issuecomment-411460300).  If some package tries to make use of `Vte-2.91.gir`, they will also necessarily need the GDK and GTK gir files.  

Adding `gnome3.gtk3` as a `propagatedBuildInput` for VTE accomplishes this.

I'm not sure whether the vte-2.91.pc file requires the GTK .pc file as well.  This didn't affect any of the stuff I was doing (and to be honest I'm not sure exactly how the .pc files work).  Although I can totally buy that the vte .pc file depends on the GTK .pc file.

As for gnutls and pcre2, I'm not sure why they are in the `propagatedBuildInputs`.  They were already there, so I just left them there.  I would be okay with taking them out if they are not actually needed, but I think this should happen in a future PR, since it is not really related to the reason I opened this PR.
