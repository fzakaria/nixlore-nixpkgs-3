From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: 4.41.0 -> 4.51.1
Date: Sat, 21 Dec 2019 15:48:37 +0000
Message-ID: <76111.rc360655205@nixpkgs.nixlore.dev>
In-Reply-To: <76111.patch.f886347d86ef@nixpkgs.nixlore.dev>
References: <76111@nixpkgs.nixlore.dev> <76111.patch.f886347d86ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76111#discussion_r360655205
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -27,14 +27,10 @@ buildPythonPackage rec {
>    checkInputs = [ pytest pytest_xdist flaky mock pexpect ];
>    inherit doCheck;
>  
> -  checkPhase = ''
> -    rm tox.ini # This file changes how py.test runs and breaks it
> -    py.test tests/cover
> -  '';

This reverts back to using `setuptoolsCheckPhase` which we are trying to avoid #71897.
I think you should try using `pytestCheckHook` instead.
