From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: include numpy in python environment
Date: Thu, 22 Mar 2018 08:04:36 +0000
Message-ID: <37595.rc176333420@nixpkgs.nixlore.dev>
In-Reply-To: <37595.rc176318534@nixpkgs.nixlore.dev>
References: <37595@nixpkgs.nixlore.dev> <37595.rc176318534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37595#discussion_r176333420
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -18,11 +18,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> -   cmakeFlags = [
> -     "-DPARAVIEW_ENABLE_PYTHON=ON"
> -     "-DPARAVIEW_INSTALL_DEVELOPMENT_FILES=ON"
> -     "-DPARAVIEW_ENABLE_EMBEDDED_DOCUMENTATION=OFF"
> -   ];
> +  # numpy is needed for the Python filters
> +  pythonWithNumpy = python.withPackages (ps: with ps; [ numpy ]);

Ok, I probably misunderstand something then: I thought we need pythonEnv both to add numpy as a dependency so it's available anywhere at all, and then needed to set the PYTHONPATH so that paraview & friends look into the correct `side-packages` directory to actually find it.
