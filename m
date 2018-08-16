From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Thu, 16 Aug 2018 09:23:03 +0000
Message-ID: <45057.rc210530487@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429677@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210530487
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  # Tell it where to find python libraries
> +  # Also cd to the same directory as the code, since it uses relative paths
> +  postFixup = ''
> +  makeWrapper "${python}/bin/python" "$out/bin/endgame-singularity" \
> +        --set PYTHONPATH "$PYTHONPATH" \
> +        --run "cd \"$out/share\"" \
> +        --add-flags "$out/share/singularity.py"

Well... it adds a flag :)

Note that the wrapped exe isn't anymore `singularity.py`. Now I wrap the python exe and tell it what to execute using `--add-flag`.
