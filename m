From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Tue, 04 Jul 2017 10:18:03 +0000
Message-ID: <27096.rc125439574@nixpkgs.nixlore.dev>
In-Reply-To: <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev> <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#discussion_r125439574
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    stdenv.cc.cc fontconfig pango cairo glib libxml2 atk gtk2 gdk_pixbuf mesa_noglu ncurses5
> +  ];
> +in stdenv.mkDerivation {
> +  name = "MaXX-${version}";
> +
> +  srcs = [
> +    (fetchurl {
> +      url = "http://maxxinteractive.com/downloads/${version}/FEDORA/MaXX-${version}-NO-ARCH.tar.gz";

Please ask upstream to provide sources in a location not mentioning the name of a Linux distribution.
