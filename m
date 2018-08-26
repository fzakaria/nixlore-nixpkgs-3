From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Sun, 26 Aug 2018 01:15:05 +0000
Message-ID: <45057.rc212812387@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc212812376@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc212812376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r212812387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    cp -R "singularity-${version}/code" "singularity-${version}/data" "$out/share/"
> +    cp -R "endgame-singularity-music-007" "$out/share/music"
> +  '';
> +
> +  # Tell it where to find python libraries
> +  # Also cd to the same directory as the code, since it uses relative paths
> +  postFixup = ''
> +  makeWrapper "${python}/bin/python" "$out/bin/endgame-singularity" \

and please use `python.interpreter`
