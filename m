From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Mon, 16 Jul 2018 20:56:11 +0000
Message-ID: <43627.rc202821901@nixpkgs.nixlore.dev>
In-Reply-To: <43627.r137593815@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev> <43627.r137593815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#discussion_r202821901
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9528,10 +9528,8 @@ with pkgs;
> [...]
>  
>    glib = callPackage ../development/libraries/glib {
> -  };
> -  glib-tested = glib.override { # checked version separate to break cycles
> -    doCheck = true;
> -    libffi = libffi.override { doCheck = true; };
> +    # dependency cycle
> +    libffi = libffi.override { doCheck = false; };

Is this override necessary? I can instantiate `glib` without it.
