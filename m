From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: link through /lib and /share from kicad.base
Date: Tue, 26 May 2020 10:30:08 +0000
Message-ID: <88923.rc430313325@nixpkgs.nixlore.dev>
In-Reply-To: <88923.rc430239866@nixpkgs.nixlore.dev>
References: <88923@nixpkgs.nixlore.dev> <88923.rc430239866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88923#discussion_r430313325
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -31,14 +31,15 @@ let
> [...]
> +  wxPython = python.pkgs.wxPython_4_0;
>  
>  in
>  stdenv.mkDerivation rec {
>  
>    passthru.libraries = callPackages ./libraries.nix versionConfig.libVersion;
> +  # a link to this exists as python3.pkgs.[kicad|kicad-unstable]
> +  passthru.py = python.pkgs.toPythonModule base;

can you tell me if there's anything added by `toPythonModule`?
`kicad.base` == `kicad.src` == `kicad.py` == `python3.pkgs.kicad`

i think with the bindings exposed directly (by linking `/lib` (and `/share`?))
having `kicad.py` doesn't make much sense
and `python.pkgs.kicad` makes sense as an end-point for `kicad.base` to avoid pulling in the kicad libraries if you just want the bindings
