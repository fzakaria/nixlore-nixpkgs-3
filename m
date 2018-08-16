From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Thu, 16 Aug 2018 09:20:16 +0000
Message-ID: <45057.rc210529740@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429512@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210529740
X-GitHub-Login: fgaz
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

buildPythonApplication wraps exes only in certain cases. This is not one of them, since the package type is other and we don't have anything in $out/bin
