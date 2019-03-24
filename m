From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 16:35:43 +0000
Message-ID: <57879.rc268441817@nixpkgs.nixlore.dev>
In-Reply-To: <57879.rc268437167@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.rc268437167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268441817
X-GitHub-Login: timor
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

I can do that.  Can you refer me to the place in the documentation that explains why this is the correct thing to do.
