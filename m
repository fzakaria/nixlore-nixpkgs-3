From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Sun, 16 Dec 2018 02:15:31 +0000
Message-ID: <47297.rc241965811@nixpkgs.nixlore.dev>
In-Reply-To: <47297.rc235697936@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev> <47297.rc235697936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#discussion_r241965811
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -21,6 +21,15 @@ stdenv.mkDerivation rec {
> [...]
> +                name = "fix-OSX-and-FreeBSD-build.patch";
> +                url = "https://github.com/Nuand/bladeRF/commit/0cb4ea88.diff";
> +                sha256 = "1ccpa69vz2nlpdnxprh4rd1pgphk82z5lfmbrfdkn7srw6nxl469";
> +              })
> +            ];
> +
>    # Let us avoid nettools as a dependency.
>    patchPhase = ''

@greydot Could you handle this comment? It should (hopefully) fix the darwin build :)
