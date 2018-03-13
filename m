From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 10:43:11 +0000
Message-ID: <36902.rc174083945@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc174074204@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc174074204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174083945
X-GitHub-Login: lheckemann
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

No, the actual thing that debug info refers to is the debugging symbols that map the machine code sections back to source code. Terminal output should not usually be affected, but it's up to the application developer whether that's actually the case.
