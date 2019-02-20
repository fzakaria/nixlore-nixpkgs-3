From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Wed, 20 Feb 2019 12:14:29 +0000
Message-ID: <56078.rc258454322@nixpkgs.nixlore.dev>
In-Reply-To: <56078.patch.99221c901cee@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.patch.99221c901cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258454322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-polyfield/default.nix b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  checkInputs = [
> +    coverage
> +    coveralls
> +    flake8
> +    pytest
> +    pytestcov
> +    tox

```suggestion
```
You need to look into their `tox.ini` which specifies that `py.test tests` should be set as `checkPhase`.
