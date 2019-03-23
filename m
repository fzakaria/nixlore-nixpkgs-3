From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.pplpy: init at 0.8.4
Date: Sat, 23 Mar 2019 11:29:34 +0000
Message-ID: <56911.rc268391561@nixpkgs.nixlore.dev>
In-Reply-To: <56911.rc268391098@nixpkgs.nixlore.dev>
References: <56911@nixpkgs.nixlore.dev> <56911.rc268391098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56911#discussion_r268391561
X-GitHub-Login: timokau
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

Their [readme](https://pypi.org/project/pplpy/) specifies

> gmpy2: version 2.1.0a4 from sources

There is a beta release coming probably soonish (https://github.com/aleaxit/gmpy/issues/199), so maybe upgrading after that makes sense.

(I meant to ping you in the PR, not domenkozar. Damn autocomplete)
