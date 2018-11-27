From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Tue, 27 Nov 2018 21:16:06 +0000
Message-ID: <49409.rc236849042@nixpkgs.nixlore.dev>
In-Reply-To: <49409.patch.cfaf696a7b56@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.patch.cfaf696a7b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236849042
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/1_x.nix b/pkgs/development/python-modules/cairosvg/1_x.nix
> @@ -0,0 +1,34 @@
> [...]
> +  checkPhase = ''
> +    FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf nosetests .
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://cairosvg.org;
> +    license = licenses.lgpl3;
> +    description = "SVG converter based on Cairo";

is it intentional that you didn't add yourself as maintainer here (IIRC we don't have a hard rule for that, but I prefer to merge packages to `master` that have a maintainer :))
