From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoints: fix python2 build
Date: Tue, 30 Oct 2018 13:55:24 +0000
Message-ID: <49458.rc229315080@nixpkgs.nixlore.dev>
In-Reply-To: <49458.rc229309248@nixpkgs.nixlore.dev>
References: <49458@nixpkgs.nixlore.dev> <49458.rc229309248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49458#discussion_r229315080
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/entrypoints/default.nix b/pkgs/development/python-modules/entrypoints/default.nix
> @@ -19,8 +20,15 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = lib.optional (!isPy3k) configparser;
>  
> +  # On python2 with pytest 3.9.2 (not with pytest 3.7.4) the test_bad
> +  # test fails. It tests that a warning (exectly one) is thrown on a "bad"
> +  # path. The pytest upgrade added some warning, resulting in two warnings
> +  # being thrown.
> +  # upstream: https://github.com/takluyver/entrypoints/issues/23
> +  pyTestArgs = if isPy27 then "-k 'not test_bad'" else "";

You're right, that should've been a let expression. I merged a bit too quick. The way it is now should just add a `pyTestArgs` environment variable though, or does `buildPythonPackage` handle this different from `mkDerivation`? Do you want me to make a new PR to use `let` instead?
