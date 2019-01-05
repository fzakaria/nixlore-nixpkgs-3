From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 00:29:12 +0000
Message-ID: <53422.rc245455826@nixpkgs.nixlore.dev>
In-Reply-To: <53422@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245455826
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, pythonPackages, fetchFromGitHub, snappy, cffi }:
> +
> +buildPythonPackage rec {
> +  name = "python-snappy";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {

Any reason why we shouldn't use `fetchPypi`? https://pypi.org/project/python-snappy/
