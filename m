From: "gabesoft" <gabesoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bcolz init at 1.1.2
Date: Tue, 26 Sep 2017 14:55:30 +0000
Message-ID: <29627.rc141082348@nixpkgs.nixlore.dev>
In-Reply-To: <29627.rc140976106@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev> <29627.rc140976106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627#discussion_r141082348
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcolz/default.nix b/pkgs/development/python-modules/bcolz/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, numpy, mock, setuptools_scm, isPy27, isPy35 }:
> +
> +buildPythonPackage rec {
> +    pname = "bcolz";
> +    version = "1.1.2";
> +    name = "${pname}-${version}";
> +
> +    disabled = !(isPy35 || isPy27);

You're right. Removed.
