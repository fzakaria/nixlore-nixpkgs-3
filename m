From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Thu, 29 Mar 2018 08:23:26 +0000
Message-ID: <38022.rc177983997@nixpkgs.nixlore.dev>
In-Reply-To: <38022.r107960707@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.r107960707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177983997
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -1,42 +1,48 @@
> [...]
> -    (with python2Packages; [ jinja2 numpy psycopg2 pygments requests python2Packages.qscintilla sip ]);
> +  src = fetchurl {
> +    url = "http://qgis.org/downloads/qgis-${version}.tar.bz2";
> +    sha256 = "1m24kjl784csbv0dgx1wbdwg8r92cpc1j718aaw85p7vgicm8acy";
> +  };
>  
> -  nativeBuildInputs = [ cmake makeWrapper ];
> +  pythonBuildInputs = [ python3Packages.qscintilla python3Packages.gdal ] ++

This should go into ` let ... in` expression.
