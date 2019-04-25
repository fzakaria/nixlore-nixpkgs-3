From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideTools: Use fetchFromGitHub and update meta
Date: Thu, 25 Apr 2019 09:33:04 +0000
Message-ID: <57108.rc278469947@nixpkgs.nixlore.dev>
In-Reply-To: <57108.rc266389866@nixpkgs.nixlore.dev>
References: <57108@nixpkgs.nixlore.dev> <57108.rc266389866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57108#discussion_r278469947
X-GitHub-Login: FlorianFranzen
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

Ok, done.
