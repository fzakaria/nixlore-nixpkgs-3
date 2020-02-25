From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goattracker: init at 2.75
Date: Tue, 25 Feb 2020 14:09:05 +0000
Message-ID: <81025.rc383900261@nixpkgs.nixlore.dev>
In-Reply-To: <81025.patch.a0174b4e2f35@nixpkgs.nixlore.dev>
References: <81025@nixpkgs.nixlore.dev> <81025.patch.a0174b4e2f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81025#discussion_r383900261
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/goattracker/default.nix b/pkgs/applications/audio/goattracker/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  prePatch = "make clean";
> +
> +  # The destination does not get created automatically.
> +  preBuild = "mkdir -p $out/bin";
> +
> +  # Other files get installed during the build phase.
> +  installPhase = ''
> +    convert goattrk2.bmp goattracker.png

The spec requires a png file, but I'm not sure if depending on imagemagick is ok or if I should just drop the icon.
edit: it seems like a handful of packages already does this
