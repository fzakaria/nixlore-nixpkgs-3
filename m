From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideTools: Use fetchFromGitHub and update meta
Date: Thu, 25 Apr 2019 09:06:15 +0000
Message-ID: <57108.rc278459668@nixpkgs.nixlore.dev>
In-Reply-To: <57108.rc266386025@nixpkgs.nixlore.dev>
References: <57108@nixpkgs.nixlore.dev> <57108.rc266386025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57108#discussion_r278459668
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/tools.nix b/pkgs/development/python-modules/pyside/tools.nix
> @@ -13,7 +13,8 @@ buildPythonPackage rec {
>  
>    enableParallelBuilding = true;
>  
> -  buildInputs = [ cmake pyside qt4 pysideShiboken ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ pyside qt4 pysideShiboken ];

Looks like that was already fixed in master by now.
