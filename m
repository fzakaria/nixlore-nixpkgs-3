From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 10:28:00 +0000
Message-ID: <36902.rc174079550@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc174074204@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc174074204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174079550
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -29,19 +37,41 @@ stdenv.mkDerivation rec {
> [...]
> +  # installed frameworks
> +  # QGIS_MACAPP_BUNDLE=0 stops the installer copying the Qt binaries into the
> +  # installation which causes havoc
> +  cmakeFlags = stdenv.lib.optional withGrass "-DGRASS_PREFIX7=${grass}/${grass.name}"
> +               ++ stdenv.lib.optional stdenv.isDarwin
> +                    (["-DCMAKE_FIND_FRAMEWORK=never"]
> +                      ++ ["-DQGIS_MACAPP_BUNDLE=0"]);
> +#                     ++ ["-DCMAKE_BUILD_TYPE=RelWithDebInfo"];

Well it's a graphical application. Building with debug info makes the terminal output very verbose as you use the gui.
