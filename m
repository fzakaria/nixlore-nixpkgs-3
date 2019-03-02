From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Sat, 02 Mar 2019 02:55:11 +0000
Message-ID: <56486.rc261809851@nixpkgs.nixlore.dev>
In-Reply-To: <56486.patch.9bcdf81708e6@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev> <56486.patch.9bcdf81708e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#discussion_r261809851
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

On https://qgis.org, the current tagline is
> A Free and Open Source Geographic Information System

Maybe we should base `meta.description` on that, rather than boldly claiming "user-frienliness"?
