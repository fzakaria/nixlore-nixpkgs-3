From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 10:46:05 +0000
Message-ID: <27379.rc127431398@nixpkgs.nixlore.dev>
In-Reply-To: <27379.rc127430178@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.rc127430178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127431398
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django_tagging/default.nix b/pkgs/development/python-modules/django_tagging/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, fetchurl, django }:
> +
> +buildPythonPackage rec {
> +  name = "django-tagging-0.4.5";
> +
> +  src = fetchurl {

I recommend making several changes at the same time. Most importantly is using

1. `fetchPypi` when possible
2. have `pname`, `version` and `name` attributes so we can more easily update packages

Example https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jupyter_client/default.nix
