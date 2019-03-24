From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 17:16:07 +0000
Message-ID: <57879.rc268443415@nixpkgs.nixlore.dev>
In-Reply-To: <57879.rc268437167@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.rc268437167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268443415
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/tools.nix b/pkgs/development/python-modules/pyside/tools.nix
> @@ -13,7 +13,9 @@ buildPythonPackage rec {
>  
>    enableParallelBuilding = true;
>  
> -  buildInputs = [ cmake pyside qt4 pysideShiboken ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ pyside qt4 pysideShiboken ];

See e.g. https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#what-inputs-do-setup_requires-install_requires-and-tests_require-map-to and "Handling dependencies" under https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#developing-with-python.
