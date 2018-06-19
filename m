From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspace: init at 0.11.1
Date: Tue, 19 Jun 2018 01:30:28 +0000
Message-ID: <42149.rc196272196@nixpkgs.nixlore.dev>
In-Reply-To: <42149.rc196083587@nixpkgs.nixlore.dev>
References: <42149@nixpkgs.nixlore.dev> <42149.rc196083587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42149#discussion_r196272196
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/openspace/default.nix b/pkgs/applications/science/astronomy/openspace/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  
> +  buildInputs = [
> +    makeWrapper cmake
> +    curl boost gdal glew soil
> +    libX11 libXi libXxf86vm libXcursor libXrandr libXinerama
> +  ];
> +
> +  patches = [

Done with `fetchurl`. I tried the `fetchpatch` method but it did not succeed because the commit patch was not applicable (the version of the file before the commit and the version of the source tree one did not match).
