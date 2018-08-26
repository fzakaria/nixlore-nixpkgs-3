From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Sun, 26 Aug 2018 01:18:55 +0000
Message-ID: <45057.rc212812425@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429512@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r212812425
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    cp -R "endgame-singularity-music-007" "$out/share/music"
> +  '';
> +
> +  # Tell it where to find python libraries
> +  # Also cd to the same directory as the code, since it uses relative paths
> +  postFixup = ''
> +  makeWrapper "${python}/bin/python" "$out/bin/endgame-singularity" \
> +        --set PYTHONPATH "$PYTHONPATH" \

Maybe it would be a little more beautiful to just symlink `$out/share/singularity.py` to `$out/bin/endgame-singularity` in the `installPhase` and then add `--run ...` to `makeWrapperArgs`. Would that work? However, I think it's also ok as it is.
