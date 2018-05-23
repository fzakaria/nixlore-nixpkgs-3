From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 16:42:57 +0000
Message-ID: <40995.rc190320209@nixpkgs.nixlore.dev>
In-Reply-To: <40995.rc190318850@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev> <40995.rc190318850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#discussion_r190320209
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
> @@ -46,6 +46,11 @@ buildPythonPackage rec {
>      py.test
>    '';
>  
> +  patches = [
> +    # https://github.com/fplll/fpylll/issues/121
> +    ./readme-encoding.patch

Yeah apparently the author is thinking about cutting a new release that includes that fix, so maybe its worth waiting for that (https://trac.sagemath.org/ticket/25404#comment:8).
