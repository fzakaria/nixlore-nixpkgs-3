From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix all plugins build
Date: Mon, 01 May 2017 20:48:29 +0000
Message-ID: <25393.rc114198460@nixpkgs.nixlore.dev>
In-Reply-To: <25393.rc114150490@nixpkgs.nixlore.dev>
References: <25393@nixpkgs.nixlore.dev> <25393.rc114150490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25393#discussion_r114198460
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -23,7 +23,10 @@ let
>    }
>    // a
>      # don't call this gimp-* unless you want nix replace gimp by a plugin :-)
> -  // { name = "${a.name}-${gimp.name}-plugin"; }
> +  // {
> +      name = "${a.name}-${gimp.name}-plugin";
> +      buildInputs = [ gimp gimp.gtk glib pkgconfig ] ++ (a.buildInputs or []);

Thinked about split  nativeBuildInputs, but was urge to rebuild my system. Will do.
