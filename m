From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 16:03:30 +0000
Message-ID: <44086.rc251037766@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251037766
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, python
> +, django, django-crispy-forms, djangorestframework, mock, pytz }:
> +
> +buildPythonPackage rec {
> +  pname = "django-filter";
> +  version = "2.0.0";
> +

We need to use the `disabled` parameter to respect https://github.com/carltongibson/django-filter/blob/8e917de6c90d3d5512d71bae05dc463ecaebc88b/setup.py#L59
