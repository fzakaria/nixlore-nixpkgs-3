From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-csp: init at 3.5
Date: Thu, 11 Jul 2019 14:44:32 +0000
Message-ID: <64576.rc302582439@nixpkgs.nixlore.dev>
In-Reply-To: <64576@nixpkgs.nixlore.dev>
References: <64576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64576#discussion_r302582439
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-csp-nonce/default.nix b/pkgs/development/python-modules/django-csp-nonce/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchPypi, buildPythonPackage, django }:
> +
> +buildPythonPackage rec {
> +  pname = "django_csp";

```suggestion
  pname = "django-csp";
```

We'd like to normalize `pname` in this manner.

You'll need to change the `pname` in `fetchPypi` or else the fetch will break.
