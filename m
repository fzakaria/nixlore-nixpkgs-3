From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysdl2: init at 0.9.6
Date: Fri, 30 Mar 2018 07:34:15 +0000
Message-ID: <36506.rc178246495@nixpkgs.nixlore.dev>
In-Reply-To: <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
References: <36506@nixpkgs.nixlore.dev> <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36506#discussion_r178246495
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    substituteInPlace sdl2/sdlgfx.py --replace \
> +     "DLL(\"SDL2_gfx\")" "DLL('${SDL2_gfx}/lib/libSDL2_gfx${stdenv.hostPlatform.extensions.sharedLibrary}')"
> +    substituteInPlace sdl2/sdlmixer.py --replace \
> +     "DLL(\"SDL2_mixer\")" "DLL('${SDL2_mixer}/lib/libSDL2_mixer${stdenv.hostPlatform.extensions.sharedLibrary}')"
> +  '';
> +
> +  meta = {
> +    description = "PySDL2 is a wrapper around the SDL2 library and as such similar to the discontinued PySDL project. In contrast to PySDL, it has no licensing restrictions, nor does it rely on C code, but uses ctypes instead.";

The description should be fixed:
https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
