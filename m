From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Wed, 30 Jan 2019 08:57:31 +0000
Message-ID: <50939.rc252164305@nixpkgs.nixlore.dev>
In-Reply-To: <50939.patch.5611397f336d@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev> <50939.patch.5611397f336d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#discussion_r252164305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -1,62 +1,79 @@
> [...]
> +  goPackagePath = "github.com/sylabs/singularity";
> +  goDeps = ./deps.nix;
> +
> +  buildInputs = [ go removeReferencesTo utillinux openssl which makeWrapper ];
> +  propagatedBuildInputs = [ coreutils squashfsTools ];
>  
> -  enableParallelBuilding = true;
> +  outputs = [ "out" ];

I would drop this and move everything else required to `$bin`.
We still have `$bin` in `buildGoPackage` for historic reasons...
some day we might get rid of it.
