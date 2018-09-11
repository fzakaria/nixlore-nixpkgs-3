From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Tue, 11 Sep 2018 08:23:15 +0000
Message-ID: <46500.rc216583992@nixpkgs.nixlore.dev>
In-Reply-To: <46500.rc216579203@nixpkgs.nixlore.dev>
References: <46500@nixpkgs.nixlore.dev> <46500.rc216579203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500#discussion_r216583992
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flakes/default.nix b/pkgs/development/python-modules/pytest-flakes/default.nix
> @@ -11,7 +11,12 @@ buildPythonPackage rec {
> [...]
> +
> +  # disable one test case that looks broken
> +  postPatch = ''
> +    substituteInPlace test_flakes.py --replace "test_syntax_error" "notest_syntax_error"
> +  '';
>  
>    checkPhase = ''
>      py.test test_flakes.py

thanks, done.
