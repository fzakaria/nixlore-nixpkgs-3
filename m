From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nipype: 1.1.5 -> 1.1.7
Date: Sat, 05 Jan 2019 11:00:02 +0000
Message-ID: <53254.rc245474438@nixpkgs.nixlore.dev>
In-Reply-To: <53254.rc244926871@nixpkgs.nixlore.dev>
References: <53254@nixpkgs.nixlore.dev> <53254.rc244926871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53254#discussion_r245474438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
> @@ -66,18 +71,34 @@ buildPythonPackage rec {
> [...]
>      xvfbwrapper
>    ] ++ stdenv.lib.optional (!isPy3k) [
>      configparser
>      futures
>    ];
>  
> -  checkInputs = [ pytest mock pytestcov pytest_xdist pytest-forked codecov which glibcLocales ];
> +  buildInputs = [

Here they say they want users to be able to run the tests:
https://github.com/nipy/nipype/pull/2649#issuecomment-407821835
So, strictly speaking, it's not a requirement to use the library. Therefore, I am of the opinion we should patch `pytest*` out of `REQUIRES`. Of course, it's only an improvement.
