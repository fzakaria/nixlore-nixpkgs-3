From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geis: fix python programs
Date: Sun, 21 Jan 2018 09:23:04 +0000
Message-ID: <34036.rc162805445@nixpkgs.nixlore.dev>
In-Reply-To: <34036.patch.aa54ac3b512b@nixpkgs.nixlore.dev>
References: <34036@nixpkgs.nixlore.dev> <34036.patch.aa54ac3b512b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34036#discussion_r162805445
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geis/default.nix b/pkgs/development/libraries/geis/default.nix
> @@ -25,8 +31,19 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ atk dbus_libs evemu frame gdk_pixbuf gobjectIntrospection grail
> +    gtk3 libX11 libXext libXi libXtst pango python3Packages.python xorgserver
> +  ];
> +
> +  preFixup = ''
> +    buildPythonPath "$out $pythonPath"
> +    gappsWrapperArgs+=(--prefix PYTHONPATH : "$program_PYTHONPATH")
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$out/lib")

Patching the code to hardcode a path to the required libraries is the preferred solution.
