From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Thu, 19 Jul 2018 17:24:26 +0000
Message-ID: <43823.rc203808399@nixpkgs.nixlore.dev>
In-Reply-To: <43823.patch.e06ecf6824b7@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev> <43823.patch.e06ecf6824b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#discussion_r203808399
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -9,28 +9,19 @@ buildPythonPackage rec {
> [...]
>  
>    checkInputs = [ pytest pytest_xdist flaky mock ];
>    propagatedBuildInputs = [ attrs coverage ] ++ lib.optional (!isPy3k) [ enum34 ];
>  
>    inherit doCheck;
>  
> -  # https://github.com/DRMacIver/hypothesis/issues/300
> -  checkPhase = ''

This likely should be kept as well, unless they've changed their `tox.ini` to reduce the test scope.
