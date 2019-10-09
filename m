From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Wed, 09 Oct 2019 23:40:57 +0000
Message-ID: <70535.rc333278053@nixpkgs.nixlore.dev>
In-Reply-To: <70535.patch.683944b39764@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.patch.683944b39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r333278053
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -1,22 +1,32 @@
> [...]
> +          file=$1
> +          if [[ -e $out/data/$file ]];
> +            then
> +            mv $out/data/$file $out/data/$file.${name}.${version};
> +          fi
> +        }
> +        fixConflicts README
> +        fixConflicts History

A more robust approach would be to instead change installation path from "$out/data" to something of the form like "$out/share/Geant4-10.5.1/data/G4ABLA3.1" (I took this path from the "bin/geant4.sh").
