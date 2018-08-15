From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Wed, 15 Aug 2018 10:48:34 +0000
Message-ID: <45057.rc210232623@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210225195@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210225195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210232623
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp -R singularity-${version}/code singularity-${version}/data $out/share/
> +    cp -R endgame-singularity-music-007 $out/share/music
> +  '';
> +
> +  # Tell it where to find python libraries
> +  # Also cd to the same directory as the code, since it uses relative paths
> +  postFixup = ''
> +  makeWrapper "$out/share/singularity.py" "$out/bin/singularity" \

We do already have one other package with the same name: https://github.com/singularityware/singularity

But I guess conflicts can't be entirely avoided. Its your call. Changing the name from the upstream default might cause confusion.
