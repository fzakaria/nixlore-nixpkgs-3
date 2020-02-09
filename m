From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:31:23 +0000
Message-ID: <79416.rc376812894@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.0f76b3c61dac@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.0f76b3c61dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376812894
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-dbus-proxy/default.nix b/pkgs/development/libraries/xdg-dbus-proxy/default.nix
> @@ -9,9 +17,20 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ glib ];
> -  checkInputs = [ dbus ];
> +  nativeBuildInputs = [
> +    pkgconfig
> +    libxslt
> +    docbook_xsl
> +    docbook_xml_dtd_43
> +  ];

I'm noticing this isn't even a library? The output is just a single executable `xdg-dbus-proxy`, and we're missing `wrapGAppsHook`. This also concerns me if it's needed in PATH and it's not there.
