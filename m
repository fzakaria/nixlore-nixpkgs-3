From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Tue, 05 Jun 2018 17:49:14 +0000
Message-ID: <41365.rc193163302@nixpkgs.nixlore.dev>
In-Reply-To: <41365.rc193160011@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.rc193160011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193163302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,47 @@
> [...]
> +    url = "mirror://gnome/sources/${pName}/${versions.majorMinor version}/${name}.tar.xz";
> +    sha256 = "0vkan52ab9vrkknnv8y4f1cspk8x7xd10qx92xk9ys71p851z2b1";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig intltool ];
> -  buildInputs = [ python popt atk libX11 libICE xorg.libXtst libXi
> -                  dbus-glib at-spi2-core libSM ];
> +  nativeBuildInputs = [ removeReferencesTo meson ninja pkgconfig ];

Well, those packages should not get into closure. As mentioned in https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394786610, the build would have to include their store paths to the resulting package. If that happened, it should be reported as a bug. Just run `nix-store -q --references result/` to check the closure.

Also just adding `removeReferencesTo` to dependencies will not do anything – you would have to call `remove-references-to` manually in one of the phases.
