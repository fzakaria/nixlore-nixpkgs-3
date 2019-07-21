From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: init at 1.2.6.1
Date: Sun, 21 Jul 2019 18:20:11 +0000
Message-ID: <65085.rc305629990@nixpkgs.nixlore.dev>
In-Reply-To: <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
References: <65085@nixpkgs.nixlore.dev> <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65085#discussion_r305629990
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ bzip2 qt5.full libnova proj openjpeg libpng makeWrapper ];
> +  cmakeFlags="-DOPENJPEG_INCLUDE_DIR=${openjpeg.dev}/include/openjpeg-2.3";
> +  postInstall = ''makeWrapper $out/XyGrib/XyGrib $out/bin/XyGrib'';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://opengribs.org;
> +    description = "Weather Forecast Visualization";
> +    longDescription = ''XyGrib is a leading opensource weather visualization package that now interacts with OpenGribs's Grib server providing a choice of global and large area atmospheric and wave models.'';

Please split it into multiple lines, you're already using the quotes that support that :)
