From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Sat, 29 Feb 2020 04:00:30 +0000
Message-ID: <81317.rc385998591@nixpkgs.nixlore.dev>
In-Reply-To: <81317.rc385906978@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev> <81317.rc385906978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#discussion_r385998591
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -74,7 +75,18 @@ common =
> [...]
> +	    --subst-var-by bash ${bash}/bin/bash \
> +	    --subst-var-by coreutils ${coreutils} \
> +	    --subst-var-by bzip2 ${bzip2}/bin/bzip2 \
> +	    --subst-var-by gzip ${gzip}/bin/gzip \
> +	    --subst-var-by xz ${xz}/bin/xz \
> +	    --subst-var-by tar ${gnutar}/bin/tar \
> +	    --subst-var-by tr ${coreutils}/bin/tr
> +	  mv tmp/config.nix.in corepkgs/config.nix.in

It seemed it did that again - can you take another look?
