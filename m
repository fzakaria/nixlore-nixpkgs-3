From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draftsight: init at 2017-SP1
Date: Tue, 02 May 2017 15:33:18 +0000
Message-ID: <25441.rc114347991@nixpkgs.nixlore.dev>
In-Reply-To: <25441.patch.7680f83f9d58@nixpkgs.nixlore.dev>
References: <25441@nixpkgs.nixlore.dev> <25441.patch.7680f83f9d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25441#discussion_r114347991
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  libPath = stdenv.lib.makeLibraryPath [ gcc.cc mesa xdg_utils
> +    dbus_tools alsaLib cups.lib fontconfig glib icu libpng12
> +    xkeyboard_config gstreamer zlib libxslt libxml2 sqlite orc libX11
> +    libXcursor libXrandr libxcb libXi libSM libICE libXrender
> +    libXcomposite ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Professional-grade 2D design and drafting solution from Dassault Systèmes that lets you create, edit, view and mark up any kind of 2D CAD drawing.";

Maybe add a short description and a full `longDescription`?
