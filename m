From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 08:30:41 +0000
Message-ID: <34642.rc166216810@nixpkgs.nixlore.dev>
In-Reply-To: <34642.patch.38719d170d13@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.patch.38719d170d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166216810
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi, libmysql }:
> +
> +buildPythonPackage rec {
> +  pname = "mysqlclient";
> +  version = "1.3.12";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
