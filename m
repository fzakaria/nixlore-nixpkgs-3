From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Wed, 09 May 2018 14:16:44 +0000
Message-ID: <39514.rc187054963@nixpkgs.nixlore.dev>
In-Reply-To: <39514.patch.024efc950923@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.patch.024efc950923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r187054963
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -74,69 +73,44 @@ let
> [...]
> +        sed -i 's/export G4\([A-Z]*\)DATA/#export G4\1DATA/' "$out"/bin/geant4.sh
> +      '';
>  
> -      setupHook = ./setup-hook.sh;
> +      setupHook = ./geant4-hook.sh;
> +
> +      passthru = {
> +        data = import ./datasets.nix { inherit stdenv fetchurl writeTextFile; };

ditto
