From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy: 1.3.3 -> 1.4.1 enable tests use github src
Date: Wed, 01 Jan 2020 03:00:04 +0000
Message-ID: <76755.rc362299957@nixpkgs.nixlore.dev>
In-Reply-To: <76755.rc362290416@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev> <76755.rc362290416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755#discussion_r362299957
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -35,11 +52,9 @@ buildPythonPackage rec {
>    enableParallelBuilding = true;
>  
>    checkPhase = ''
> -    runHook preCheck

Yeah so question about this. Isn't this just the way it has always been done for ALL python packages (I never see people adding precheck and postcheck for python packages)? I looked at the git blame and those lines were written 6 years ago.
