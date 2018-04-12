From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvxopt: 1.1.7 -> 1.1.9, add optional extensions
Date: Thu, 12 Apr 2018 10:27:40 +0000
Message-ID: <38780.rc181034700@nixpkgs.nixlore.dev>
In-Reply-To: <38780.patch.156e910b6d2d@nixpkgs.nixlore.dev>
References: <38780@nixpkgs.nixlore.dev> <38780.patch.156e910b6d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38780#discussion_r181034700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildInputs = [
> +    openblasCompat
> +    suitesparse
> +  ] ++ lib.optionals withGlpk [
> +    glpk
> +  ] ++ lib.optionals withGsl [
> +    gsl
> +  ];

You should be able to leave `buildInputs` out completely because they are all mentioned in `preConfigure`.
