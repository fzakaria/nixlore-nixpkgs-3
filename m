From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyexiv2: 0.3.2 -> 2.1.0
Date: Tue, 17 Mar 2020 23:50:46 +0000
Message-ID: <82771.rc394034973@nixpkgs.nixlore.dev>
In-Reply-To: <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
References: <82771@nixpkgs.nixlore.dev> <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82771#discussion_r394034973
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
> @@ -1,28 +1,46 @@
> -{ stdenv, buildPythonPackage, fetchurl, python, exiv2, scons, boost }:
> +{ stdenv, buildPythonPackage, fetchFromGitHub, python, exiv2, pybind11, pytest, psutil }:
>  
>  buildPythonPackage rec {
>    pname = "pyexiv2";
> -  version = "0.3.2";
> -  format = "other";
> +  version = "2.1.0";

```suggestion
  version = "2.1.0";
  disabled = isPy27;
```
