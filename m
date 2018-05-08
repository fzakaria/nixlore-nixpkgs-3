From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Tue, 08 May 2018 16:24:43 +0000
Message-ID: <39514.rc186787250@nixpkgs.nixlore.dev>
In-Reply-To: <39514.rc186780686@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.rc186780686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r186787250
X-GitHub-Login: tmplt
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

Well, it does make sense to store the hook within the actual derivation. I'll revert back to regular files.
