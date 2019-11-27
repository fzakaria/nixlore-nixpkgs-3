From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappindicator: remove python2
Date: Wed, 27 Nov 2019 20:11:11 +0000
Message-ID: <74359.rc351479390@nixpkgs.nixlore.dev>
In-Reply-To: <74359.patch.25b666598886@nixpkgs.nixlore.dev>
References: <74359@nixpkgs.nixlore.dev> <74359.patch.25b666598886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74359#discussion_r351479390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -25,7 +24,7 @@ in stdenv.mkDerivation rec {
>      sha256 = "17xlqd60v0zllrxp8bgq3k5a1jkj0svkqn8rzllcyjh8k0gpr46m";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig autoconf ];
> +  nativeBuildInputs = [ pkgconfig autoconf vala ];

`gobject-introspection` not needed, or falling back to pre-generated GIRs from the tarball?
