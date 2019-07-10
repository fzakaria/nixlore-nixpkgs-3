From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest_3: fix build
Date: Wed, 10 Jul 2019 06:55:22 +0000
Message-ID: <64445.rc301910011@nixpkgs.nixlore.dev>
In-Reply-To: <64445.patch.d95fd1f3883e@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev> <64445.patch.d95fd1f3883e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445#discussion_r301910011
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/3.10.nix b/pkgs/development/python-modules/pytest/3.10.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>  
>    checkInputs = [ hypothesis mock ];
>    buildInputs = [ setuptools_scm ];
> -  propagatedBuildInputs = [ attrs py setuptools six pluggy more-itertools atomicwrites]
> +  propagatedBuildInputs = [ attrs py setuptools six pluggy_0_8 more-itertools atomicwrites]

We can't have multiple versions of the same library in use at the same time.
