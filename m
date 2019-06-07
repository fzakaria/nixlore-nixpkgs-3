From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-redis-lock: init at 3.3.1
Date: Fri, 07 Jun 2019 17:57:07 +0000
Message-ID: <62668.rc291694999@nixpkgs.nixlore.dev>
In-Reply-To: <62668.patch.535b2d71bcef@nixpkgs.nixlore.dev>
References: <62668@nixpkgs.nixlore.dev> <62668.patch.535b2d71bcef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62668#discussion_r291694999
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, redis
> +, pytest
> +, process-tests
> +, pkgs

```suggestion
, pkgs
, withDjango ? false, django_redis
```

There's an `extras_require` for this so we can add an argument to enable/disable the feature.
