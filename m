From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Sun, 25 Nov 2018 08:42:35 +0000
Message-ID: <50286.rc236064940@nixpkgs.nixlore.dev>
In-Reply-To: <50286.patch.0a1b7d856e44@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev> <50286.patch.0a1b7d856e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#discussion_r236064940
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  checkPhase = ''
> +    ninja test
> +  '';
> +
> +  meta = with stdenv.lib; { 
> +    description = "Easy to use 2D geometry library in C++";
> +    homepage = https://gitlab.com/inkscape/lib2geom;
> +    license = [ licenses.lgpl21Plus licenses.mpl11 ];

```suggestion
    license = [ licenses.lgpl21 licenses.mpl11 ];
```
Headers in source files don't seem to mention "or any later version" for the LGPL
