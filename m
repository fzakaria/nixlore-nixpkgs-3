From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AntTweakBar: init at 1.16
Date: Sat, 03 Feb 2018 09:08:22 +0000
Message-ID: <34540.rc165809490@nixpkgs.nixlore.dev>
In-Reply-To: <34540.rc165791658@nixpkgs.nixlore.dev>
References: <34540@nixpkgs.nixlore.dev> <34540.rc165791658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34540#discussion_r165809490
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/AntTweakBar/default.nix b/pkgs/development/libraries/AntTweakBar/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    longDescription = ''
> +      A small and easy-to-use C/C++ library that allows to quickly add a light
> +      and intuitive graphical user interface into graphic applications based on OpenGL
> +      (compatibility and core profiles), DirectX 9, DirectX 10 or DirectX 11
> +      to interactively tweak parameters on-screen
> +    '';
> +    homepage = http://anttweakbar.sourceforge.net/doc/;
> +    license = [ stdenv.lib.licenses.libpng stdenv.lib.licenses.zlib ];

I think the point is that zlib and libpng is approximately the same license. 

https://opensource.org/licenses/Zlib

In case where two licenses make sense, a comment to explain the relation (we don't have a real consensus if it is «portions like this, portions like that» or «at your option») would be nice. But here you can just pick one.
