From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix OfBorg CI
Date: Sat, 29 Feb 2020 05:00:36 +0000
Message-ID: <81334.rc386001725@nixpkgs.nixlore.dev>
In-Reply-To: <81334.patch.31bcae154670@nixpkgs.nixlore.dev>
References: <81334@nixpkgs.nixlore.dev> <81334.patch.31bcae154670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81334#discussion_r386001725
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -17899,7 +17899,6 @@ self: {
>         description = "Shell script analysis tool";
>         license = stdenv.lib.licenses.gpl3;
>         hydraPlatforms = stdenv.lib.platforms.none;

@jonringer 
I believe this `hydraPlatforms =` line has to be removed as well, otherwise hydra won't build this derivation.

However, this line should be removed automatically the next time the haskell packages are updated.
