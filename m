From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: hypothesis, pylibmc, ldap, pylint: minor build fixes
Date: Mon, 29 May 2017 06:42:18 +0000
Message-ID: <26198.rc118874057@nixpkgs.nixlore.dev>
In-Reply-To: <26198.patch.7bbb9824ac0c@nixpkgs.nixlore.dev>
References: <26198@nixpkgs.nixlore.dev> <26198.patch.7bbb9824ac0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26198#discussion_r118874057
X-GitHub-Login: FRidh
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

`pytest_xdist` is an optional dependency (although I guess `flake8` and `flaky` are as well). Did you check evaluation? Its always tricky with `pytest` and `hypothesis` regarding infinite recursion
