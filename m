From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: init at 2.1.0
Date: Wed, 19 Jun 2019 22:45:21 +0000
Message-ID: <63504.rc295553716@nixpkgs.nixlore.dev>
In-Reply-To: <63504.patch.1cad1ecddb37@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev> <63504.patch.1cad1ecddb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504#discussion_r295553716
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchPypi
> +, django
> +, buildPythonPackage
> +}:
> +buildPythonPackage rec {
> +

Since this package requires Python>=3.4, please add this.
```suggestion
  broken = isPy2;
```
