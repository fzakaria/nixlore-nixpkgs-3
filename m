From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simgrid 3.15 -> 3.17
Date: Mon, 27 Nov 2017 17:23:39 +0000
Message-ID: <32114.rc153265206@nixpkgs.nixlore.dev>
In-Reply-To: <32114.patch.42ec4556bd30@nixpkgs.nixlore.dev>
References: <32114@nixpkgs.nixlore.dev> <32114.patch.42ec4556bd30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32114#discussion_r153265206
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -78,12 +109,9 @@ stdenv.mkDerivation rec {
> [...]
> -
>      homepage = http://simgrid.gforge.inria.fr/;
> -
> -    license = stdenv.lib.licenses.lgpl2Plus;
> -
> -    maintainers = [ ];
> -    platforms = stdenv.lib.platforms.gnu;  # arbitrary choice
> +    maintainers = with maitainers; [ mickours ];

Typo (`maitainers`). Probably whats causing the evaluation to fail.
