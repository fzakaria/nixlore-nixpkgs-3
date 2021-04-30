From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Fri, 30 Apr 2021 20:07:48 +0000
Message-ID: <82410.rc624161815@nixpkgs.nixlore.dev>
In-Reply-To: <82410.patch.80748d278918@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.patch.80748d278918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r624161815
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, joblib
> +, numexpr
> +, numpy
> +, osqp
> +, pandas
> +, pytestCheckHook
> +, scikitlearn
> +, scipy

Most packages tend to sort these by group/type of package, so it should be something like
```suggestion
, fetchPypi
, cython
, ecos
, joblib
, numexpr
, numpy
, osqp
, pandas
, scikitlearn
, scipy
  # Test inputs
, pytestCheckHook
```
