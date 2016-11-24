From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 24 Nov 2016 10:36:00 +0000
Message-ID: <20670.rc89472043@nixpkgs.nixlore.dev>
In-Reply-To: <20670.rc89447419@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev> <20670.rc89447419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#discussion_r89472043
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14627,11 +14627,14 @@ in
> [...]
>    };
>  
> -  spotify = callPackage ../applications/audio/spotify {
> -    inherit (gnome2) GConf;
> -    libgcrypt = libgcrypt_1_5;
> -    libpng = libpng12;
> -  };
> +  spotify_mac = callPackage ../applications/audio/spotify/darwin.nix {};

shouldn't it pick the correct derivation based on the platform.
