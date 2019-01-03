From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nipype: 1.1.5 -> 1.1.7
Date: Thu, 03 Jan 2019 07:49:01 +0000
Message-ID: <53254.rc244926871@nixpkgs.nixlore.dev>
In-Reply-To: <53254.patch.9619e6a7f6cd@nixpkgs.nixlore.dev>
References: <53254@nixpkgs.nixlore.dev> <53254.patch.9619e6a7f6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53254#discussion_r244926871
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

These are typically *only* checkInputs
