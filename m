From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sat, 19 Oct 2019 19:28:13 +0000
Message-ID: <70535.rc336750597@nixpkgs.nixlore.dev>
In-Reply-To: <70535.patch.683944b39764@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.patch.683944b39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r336750597
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -1,22 +1,25 @@
> [...]
>        dontBuild = true;
>        dontConfigure = true;
>  
> +      # Fix conflict between READMEs of various packages
>        installPhase = ''
> -        mkdir -p $out/data
> -        mv ./* $out/data
> +        OUTDIR=$out/share/${pname}-${pver}/data/${name}${version}

This line can be moved out to the derivation:
```nix
stdenv.mkDerivation {
  # ...
  datadir = "${placeholder "out"}/share/Geant4-${geant_version}/data/${name}${version}";
  installPhase = ''
    mkdir "$datadir"
    mv ./* "$datadir"
  '';
  # ...
}
```
Then it can be used as `@datadir@` in the setup hook, it will be also available for introspection (e.g. `geant4.data.G4NDL.datadir`) from different derivations.
I propose we hardcode the "Geant4" bit. Also could rename `pver` to something more readable like `geant_version`
