From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: link through /lib and /share from kicad.base
Date: Tue, 26 May 2020 08:55:13 +0000
Message-ID: <88923.rc430258308@nixpkgs.nixlore.dev>
In-Reply-To: <88923.rc430239866@nixpkgs.nixlore.dev>
References: <88923@nixpkgs.nixlore.dev> <88923.rc430239866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88923#discussion_r430258308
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

a link to the module exists there
independently defining it there would result in not only duplicating the same snippet at least 4 times
but risk breaking stuff if a pname changes (for example you couldn't do an ad-hoc `(kicad.override {pname ="kicad-testing"; change=otherStuff;};).py` )
