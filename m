From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Mon, 04 Mar 2019 21:56:42 +0000
Message-ID: <56486.rc262261003@nixpkgs.nixlore.dev>
In-Reply-To: <56486.rc261809851@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev> <56486.rc261809851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#discussion_r262261003
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +                 "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/share/sip/PyQt5"
> +                 "-DQSCI_SIP_DIR=${python3Packages.qscintilla-qt5}/share/sip/PyQt5" ] ++
> +                 stdenv.lib.optional withGrass "-DGRASS_PREFIX7=${grass}/${grass.name}";
> +
> +  meta = {
> +    description = "User friendly Open Source Geographic Information System";

Um ... in https://github.com/NixOS/nixpkgs/compare/f93dc9835a3d8ff34af5eae4a6db55f28ac55eb5..d7c8868312325f7a05c1a9a6cccf281fcf76c00e you've changed the description of GRASS instead of QGIS.
