From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpv: 0.1 -> 0.3.9
Date: Sat, 10 Aug 2019 20:24:44 +0000
Message-ID: <66351.rc312714310@nixpkgs.nixlore.dev>
In-Reply-To: <66351.patch.0f854918929f@nixpkgs.nixlore.dev>
References: <66351@nixpkgs.nixlore.dev> <66351.patch.0f854918929f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66351#discussion_r312714310
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
> @@ -1,25 +1,33 @@
> [...]
> -  patchPhase = "substituteInPlace mpv.py --replace libmpv.so ${pkgs.mpv}/lib/libmpv.so";
> +  buildInputs = [ mpv ];
>  
> -  meta = with stdenv.lib; {
> +  postPatch = ''
> +    substituteInPlace mpv.py \
> +      --replace "sofile = ctypes.util.find_library('mpv')" \
> +                'sofile = "${mpv}/lib/libmpv.so"'

You need to use `${stdenv.targetPlatform.extensions.sharedLibrary}` here instead of `.so` for it to work on platforms like darwin that use e.g. `.dylib` instead.
