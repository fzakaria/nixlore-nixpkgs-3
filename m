From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.morphys: init at 1.0
Date: Sun, 29 Mar 2020 12:25:36 +0000
Message-ID: <83202.rc399790516@nixpkgs.nixlore.dev>
In-Reply-To: <83202.patch.0a148d728da0@nixpkgs.nixlore.dev>
References: <83202@nixpkgs.nixlore.dev> <83202.patch.0a148d728da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83202#discussion_r399790516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/morphys/default.nix b/pkgs/development/python-modules/morphys/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, lib
> +}:
> +buildPythonPackage rec {
> +  pname = "morphys";
> +  version = "1.0";
> +  format = "wheel";
> +
> +  src = fetchPypi {

please fetch from github so we can avoid building from a wheel
https://github.com/mkalinski/morphys
