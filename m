From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 10:36:35 +0000
Message-ID: <27379.rc127430178@nixpkgs.nixlore.dev>
In-Reply-To: <27379.patch.071e09559e7e@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.patch.071e09559e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127430178
X-GitHub-Login: Mic92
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

do you also want to convert instances of `fetchurl` to `fetchPypi` or do you want to keep this out of scope of pull request?
