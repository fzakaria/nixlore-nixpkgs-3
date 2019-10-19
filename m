From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sat, 19 Oct 2019 17:36:41 +0000
Message-ID: <70535.rc336746621@nixpkgs.nixlore.dev>
In-Reply-To: <70535.rc333278053@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.rc333278053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r336746621
X-GitHub-Login: OmnipotentEntity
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

that's a great idea!
