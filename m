From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterhub: 0.9.4 -> 1.0.0
Date: Thu, 26 Dec 2019 00:24:20 +0000
Message-ID: <76517.rc361344031@nixpkgs.nixlore.dev>
In-Reply-To: <76517.patch.f6f2dff12f40@nixpkgs.nixlore.dev>
References: <76517@nixpkgs.nixlore.dev> <76517.patch.f6f2dff12f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76517#discussion_r361344031
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
> @@ -51,7 +51,7 @@ in
>  
>  buildPythonPackage rec {
>    pname = "jupyterhub";
> -  version = "0.9.4";
> +  version = "1.0.0";

Without the update of `sha256` this has no effect. This would build on your machine because the download is cached for the current hash (which is a tarball of 0.9.4).
