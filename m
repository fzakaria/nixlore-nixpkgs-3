From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 20 Mar 2018 21:16:00 +0000
Message-ID: <36902.rc175925164@nixpkgs.nixlore.dev>
In-Reply-To: <36902.patch.9031300f5e05@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.patch.9031300f5e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r175925164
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

Does the patch actually need to be darwin-specific? By that I mean that the functionality it patches only changes on Darwin, but it doesn't hurt other platforms, right?

The reason I ask is that it makes it more likely for Linux folks to notice shit like this breaking if it affects their builds. Imagine someone a few months from now upgrades the package and the patch breaks. The linux person updating the package won't notice and it'll break again on Darwin. If instead you make the patch unconditional, it'll break immediately and someone will know to fix it.

In general, I'd try to make things as unconditional as possible. If we were trying to be careful about downstream hash changes and such, I'd consider that, but I don't think that's true here, right?
