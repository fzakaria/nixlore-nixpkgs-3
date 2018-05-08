From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Tue, 08 May 2018 16:18:44 +0000
Message-ID: <39514.rc186785570@nixpkgs.nixlore.dev>
In-Reply-To: <39514.rc186780686@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.rc186780686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r186785570
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +      installPhase = ''
> +        mkdir -p $out/data
> +        cp -R ./* $out/data
> +      '';
> +
> +      inherit envvar;
> +      setupHook = writeTextFile {

I would not be surprised if there is some nasty corner case with it. I suppose I know one relatively harmless side-effect: if I'm not mistaken, the ```writeTextFile``` is a derivation and will "build" a new file for each architecture.
