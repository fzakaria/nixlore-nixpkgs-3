From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.pplpy: init at 0.8.4
Date: Sat, 23 Mar 2019 11:13:56 +0000
Message-ID: <56911.rc268391098@nixpkgs.nixlore.dev>
In-Reply-To: <56911.patch.008b6036f54e@nixpkgs.nixlore.dev>
References: <56911@nixpkgs.nixlore.dev> <56911.patch.008b6036f54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56911#discussion_r268391098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1877,6 +1879,18 @@ in {
>  
>    gmpy2 = callPackage ../development/python-modules/gmpy2 { };
>  
> +  # alpha release, big refactor, adds cython support
> +  # see https://github.com/aleaxit/gmpy/issues/146, https://github.com/aleaxit/gmpy/issues/199
> +  gmpy2_2_1 = (callPackage ../development/python-modules/gmpy2 {}).overridePythonAttrs (oldAttrs: rec {

We can't do that for Python packages because having different versions of the same package in `$PYTHONPATH` is not supported. You could upgrade the default gmpy2 instead.
