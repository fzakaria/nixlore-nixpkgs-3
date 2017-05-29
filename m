From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: hypothesis, pylibmc, ldap, pylint: minor build fixes
Date: Mon, 29 May 2017 11:28:28 +0000
Message-ID: <26198.rc118917827@nixpkgs.nixlore.dev>
In-Reply-To: <26198.rc118874057@nixpkgs.nixlore.dev>
References: <26198@nixpkgs.nixlore.dev> <26198.rc118874057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26198#discussion_r118917827
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis.nix b/pkgs/development/python-modules/hypothesis.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      sha256 = "1s911pd3y9hvk0hq2fr6i68dqv1ciagryhgp13wgyfqh8hz8j6zv";
>    };
>  
> -  checkInputs = stdenv.lib.optionals doCheck [ pytest flake8 flaky ];
> +  checkInputs = stdenv.lib.optionals doCheck [ pytest pytest_xdist flake8 flaky ];

Fails to build without it for me. They have a `tox.ini` that adds `-n 2` in its `addopts=`, which is an option only understood by xdist.
