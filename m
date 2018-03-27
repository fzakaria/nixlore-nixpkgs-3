From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysdl2: init at 0.9.6
Date: Tue, 27 Mar 2018 11:00:16 +0000
Message-ID: <36506.rc177384903@nixpkgs.nixlore.dev>
In-Reply-To: <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
References: <36506@nixpkgs.nixlore.dev> <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36506#discussion_r177384903
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # deliberately not in propagated build inputs; the user can decide
> +  # which library he/she wants to include.
> +  buildInputs = [ SDL2_ttf SDL2_image SDL2_gfx SDL2_mixer ];
> +  propagatedBuildInputs = [ SDL2 ];
> +  patches = [ ./PySDL2-dll.patch ];
> +  postPatch = ''
> +    substituteInPlace sdl2/dll.py --replace \
> +      "DLL(\"SDL2\")" "DLL('${SDL2}/lib/libSDL2.so')"

`stdenv.hostPlatform.extensions.sharedLibrary` instead of `.so`.
