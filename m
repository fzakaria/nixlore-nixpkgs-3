From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 20 Mar 2018 22:39:44 +0000
Message-ID: <36902.rc175944957@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc175925164@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc175925164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r175944957
X-GitHub-Login: copumpkin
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
> +  patches = [] ++ lib.optional stdenv.isDarwin [ ./no_symbolic_links.patch ];

Nope, I think it generally looks good, thanks 👍
