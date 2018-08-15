From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Wed, 15 Aug 2018 10:50:39 +0000
Message-ID: <45057.rc210233005@nixpkgs.nixlore.dev>
In-Reply-To: <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210233005
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postFixup = ''
> +  makeWrapper "$out/share/singularity.py" "$out/bin/singularity" \
> +        --set PYTHONPATH "$PYTHONPATH" \
> +        --run "cd $out/share"
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.emhsoft.com/singularity/";

The quoting is unnecessary here, nix has a URL type.
