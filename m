From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: init at 2.0.2
Date: Sat, 18 Aug 2018 04:08:37 +0000
Message-ID: <45294.rc211064330@nixpkgs.nixlore.dev>
In-Reply-To: <45294.patch.6cf391d79987@nixpkgs.nixlore.dev>
References: <45294@nixpkgs.nixlore.dev> <45294.patch.6cf391d79987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45294#discussion_r211064330
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20619,6 +20619,10 @@ with pkgs;
>  
>    petsc = callPackage ../development/libraries/science/math/petsc { };
>  
> +  scs = callPackage ../development/libraries/science/math/scs {
> +    liblapack = liblapackWithoutAtlas;
> +  };

Presumably this would be fine with atlas, but I couldn't get atlas to build on my system.  It appears to be a source-only package so that it can do optimizations for your particular host CPU, so there are no Hydra binary caches and I figured ofborg probably wouldn't like it either.
