From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mednafen: 0.9.47 -> 0.9.48, disable PIC, unversioned docs
Date: Sat, 30 Sep 2017 12:25:10 +0000
Message-ID: <29863.rc142005105@nixpkgs.nixlore.dev>
In-Reply-To: <29863.patch.5449dd2bb743@nixpkgs.nixlore.dev>
References: <29863@nixpkgs.nixlore.dev> <29863.patch.5449dd2bb743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29863#discussion_r142005105
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mednafen/default.nix b/pkgs/misc/emulators/mednafen/default.nix
> @@ -1,36 +1,30 @@
> [...]
> +    sha256 = "00i12mywhp43274aq466fwavglk5b7d8z8bfdna12ra9iy1hrk6k";
>    };
>  
> -  buildInputs =
> -  [ pkgconfig libX11 mesa freeglut libjack2 libcdio
> -    libsndfile libsamplerate SDL SDL_net zlib ];
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libX11 mesa freeglut libjack2 libcdio libsndfile libsamplerate SDL SDL_net zlib ];

Line surpassing the 80-column rule. (Just a question of good style I like to enforce)
