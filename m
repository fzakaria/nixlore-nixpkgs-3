From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 14:45:21 +0000
Message-ID: <57879.rc268437167@nixpkgs.nixlore.dev>
In-Reply-To: <57879.patch.de1634a36ee5@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.patch.de1634a36ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268437167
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

I don't get why `pyside` and `pysideShiboken` were not put in `propagatedBuildInputs` in the first place since they are Python packages. It would be nice if you could change that.
