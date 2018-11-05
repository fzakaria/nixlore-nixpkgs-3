From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Mon, 05 Nov 2018 10:48:26 +0000
Message-ID: <49776.rc230706318@nixpkgs.nixlore.dev>
In-Reply-To: <49776.patch.95373d3634d6@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev> <49776.patch.95373d3634d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#discussion_r230706318
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21203,13 +21191,7 @@ with pkgs;
> [...]
>  
> -  # We have essentially 4 permutations of liblapack: version 3.4.1 or 3.5.0,
> -  # and with or without atlas as a dependency. The default `liblapack` is 3.4.1
> -  # with atlas. Atlas, when built with liblapack as a dependency, uses 3.5.0
> -  # without atlas. Etc.
>    liblapack = callPackage ../development/libraries/science/math/liblapack {};
> -  liblapackWithoutAtlas = liblapackWithAtlas.override { atlas = null; };
> -  liblapackWithAtlas = liblapack;

`liblapackWithoutAtlas` would need to go to `aliases.nix`
