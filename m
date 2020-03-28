From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.soundcard: init at 0.3.3
Date: Sat, 28 Mar 2020 06:36:11 +0000
Message-ID: <83065.rc399627629@nixpkgs.nixlore.dev>
In-Reply-To: <83065.patch.b07b228cfc0c@nixpkgs.nixlore.dev>
References: <83065@nixpkgs.nixlore.dev> <83065.patch.b07b228cfc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83065#discussion_r399627629
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  #propagatedBuildInputs = [numpy cffi];
> +
> +  propagatedBuildInputs = with python3Packages; [ numpy cffi ] ++
> +    [ libpulseaudio ] ++ extraLibs;
> +
> +  libpulseaudioPath = stdenv.lib.makeLibraryPath [ libpulseaudio ];
> +  ldWrapperSuffix = "--suffix LD_LIBRARY_PATH : \"${libpulseaudioPath}\"";

The Python code needs to be patched to hardcode the path to the library.
