From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Tue, 08 May 2018 16:06:42 +0000
Message-ID: <39514.rc186782083@nixpkgs.nixlore.dev>
In-Reply-To: <39514.rc186780686@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.rc186780686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r186782083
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

I figured since the setup hooks were to small they could just be inlined. Is `writeTextFile` meant to be used in another way?
