From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sat, 19 Oct 2019 19:28:56 +0000
Message-ID: <70535.rc336750634@nixpkgs.nixlore.dev>
In-Reply-To: <70535.patch.683944b39764@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.patch.683944b39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r336750634
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -78,7 +78,10 @@ stdenv.mkDerivation {
>    setupHook = ./geant4-hook.sh;
>  
>    passthru = {
> -    data = import ./datasets.nix { inherit stdenv fetchurl; };
> +    data = import ./datasets.nix {
> +          inherit stdenv fetchurl pname;
> +          pver = version;

```suggestion
          geant_version = version;
```
