From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geis: fix python programs
Date: Fri, 09 Feb 2018 01:19:39 +0000
Message-ID: <34036.rc167117725@nixpkgs.nixlore.dev>
In-Reply-To: <34036.rc162805434@nixpkgs.nixlore.dev>
References: <34036@nixpkgs.nixlore.dev> <34036.rc162805434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34036#discussion_r167117725
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geis/default.nix b/pkgs/development/libraries/geis/default.nix
> @@ -25,8 +31,19 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook python3Packages.wrapPython];
> +  buildInputs = [ atk dbus_libs evemu frame gdk_pixbuf gobjectIntrospection grail
> +    gtk3 libX11 libXext libXi libXtst pango python3Packages.python xorgserver
> +  ];
> +
> +  preFixup = ''
> +    buildPythonPath "$out $pythonPath"
> +    gappsWrapperArgs+=(--prefix PYTHONPATH : "$program_PYTHONPATH")

Done
