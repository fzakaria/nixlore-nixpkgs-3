From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 10:14:42 +0000
Message-ID: <52021.rc241704148@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241704148
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  installPhase = ''
> +    make HOME=$out RSC_PATH=$out/fltrator install
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple retro style arcade side-scroller game.";
> +    longDescription = "FLTrator is a simple retro style arcade side-scroller game in which you steer a spaceship through a landscape with hostile rockets and other obstacles.

Use a multiline string here in longDescription (`''foo''`) such that leading whitespace gets properly stripped.
