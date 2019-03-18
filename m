From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideTools: Use fetchFromGitHub and update meta
Date: Mon, 18 Mar 2019 11:06:35 +0000
Message-ID: <57108.rc266389866@nixpkgs.nixlore.dev>
In-Reply-To: <57108.patch.cdf35c4f17da@nixpkgs.nixlore.dev>
References: <57108@nixpkgs.nixlore.dev> <57108.patch.cdf35c4f17da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57108#discussion_r266389866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/tools.nix b/pkgs/development/python-modules/pyside/tools.nix
> @@ -13,7 +13,8 @@ buildPythonPackage rec {
> [...]
>    enableParallelBuilding = true;
>  
> -  buildInputs = [ cmake pyside qt4 pysideShiboken ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ pyside qt4 pysideShiboken ];
>  
>    meta = {
>      description = "Tools for pyside, the LGPL-licensed Python bindings for the Qt cross-platform application and UI framework";

Change `homepage` to `https://wiki.qt.io/PySide`.
