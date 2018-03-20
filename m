From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 20 Mar 2018 15:18:57 +0000
Message-ID: <36902.rc175806633@nixpkgs.nixlore.dev>
In-Reply-To: <36902.patch.9031300f5e05@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.patch.9031300f5e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r175806633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation {
>    readline ffmpeg makeWrapper wxGTK30 netcdf geos postgresql mysql.connector-c blas ]
>      ++ (with python2Packages; [ python dateutil wxPython30 numpy ]);
>  
> +  # On Darwin the installer tries to symlink the help files into a system
> +  # directory
> +  patches = [ ./noLn.patch ];

make this optional for darwin?
