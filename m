From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Wed, 15 Aug 2018 10:50:23 +0000
Message-ID: <45057.rc210232954@nixpkgs.nixlore.dev>
In-Reply-To: <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210232954
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  makeWrapper "$out/share/singularity.py" "$out/bin/singularity" \
> +        --set PYTHONPATH "$PYTHONPATH" \
> +        --run "cd $out/share"
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.emhsoft.com/singularity/";
> +    description = "A simulation of a true AI. Go from computer to computer, pursued by the entire world. Keep hidden, and you might have a chance";

This is a bit too long for `description`. Please split it into `description` and `longDescription`. It looks like the first sentence may be a good `description`, the rest may be `longDescription`. `description` should not have a dot at the end. Maybe use `A game about a true AI` to make clear it is a game.
