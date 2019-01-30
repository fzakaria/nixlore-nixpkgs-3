From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Wed, 30 Jan 2019 22:22:34 +0000
Message-ID: <50939.rc252462615@nixpkgs.nixlore.dev>
In-Reply-To: <50939.rc252164305@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev> <50939.rc252164305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#discussion_r252462615
X-GitHub-Login: jbedo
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

Done, everything is now installed to $bin instead of $out.
