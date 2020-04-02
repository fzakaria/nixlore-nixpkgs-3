From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osqp: remove mkl dependency
Date: Thu, 02 Apr 2020 20:04:09 +0000
Message-ID: <84124.rc402578648@nixpkgs.nixlore.dev>
In-Reply-To: <84124.rc402508396@nixpkgs.nixlore.dev>
References: <84124@nixpkgs.nixlore.dev> <84124.rc402508396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84124#discussion_r402578648
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -23,16 +22,15 @@ buildPythonPackage rec {
>    dontUseCmakeConfigure = true;
>  
>    propagatedBuildInputs = [
> -    numpy
>      future
> +    numpy

Re numpy/scipy: They seem to be used in the code, I just missed them when originally packaging. It seems to still build/test fine w/o them, probably due to them being added to PYTHONPATH by some upstream package.

Numpy was in it before, just reordered. scipy is listed in requirements, missed it b/c I thought it was only needed for test but I found it in main package.
https://github.com/oxfordcontrol/osqp-python/blob/39aa8baf306b5f24a4b7d66cb0d979817a79c13f/modulepurepy/_osqp.py
