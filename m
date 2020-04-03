From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osqp: remove mkl dependency
Date: Fri, 03 Apr 2020 01:01:47 +0000
Message-ID: <84124.rc402680138@nixpkgs.nixlore.dev>
In-Reply-To: <84124.rc402508396@nixpkgs.nixlore.dev>
References: <84124@nixpkgs.nixlore.dev> <84124.rc402508396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84124#discussion_r402680138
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

re scipy: it'd originally been a test dependency, but I wanted to move it to a regular dependency b/c I found the above code in it.
