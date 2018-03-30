From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Fri, 30 Mar 2018 06:11:14 +0000
Message-ID: <38022.rc178238176@nixpkgs.nixlore.dev>
In-Reply-To: <38022.rc178236488@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.rc178236488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r178238176
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/3.0.nix b/pkgs/applications/gis/qgis/3.0.nix
> @@ -0,0 +1,50 @@
> [...]
> +, qjson, txt2tags, openssl, libzip
> +, qtbase, qtwebkit, qtsensors, qca-qt5, qtkeychain, qscintilla
> +, withGrass ? true, grass
> +}:
> +with lib;
> +let
> +  pythonBuildInputs = with python3Packages;
> +    [ python3Packages.qscintilla gdal jinja2 numpy psycopg2 pygments pyqt5 sip OWSLib six ];

Not a repeat. The "with" does not cause the "qscintilla" to be shadowed. Without the extra python3Packages the "qscintilla" passed is not the one in python3Packages but the C++ library one.
