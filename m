From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Thu, 24 May 2018 13:17:36 +0000
Message-ID: <40995.rc190581290@nixpkgs.nixlore.dev>
In-Reply-To: <40995.rc190318850@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev> <40995.rc190318850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#discussion_r190581290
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

I've updated to release `0.4.1` which includes the fix. I had to change from `fetchPyPi` to `fetchFromGitHub` since its not on PyPi yet, is that a problem? I think fetching straight from the source is better anyways if pypi doesn't have any other advantages.
