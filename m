From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoints: fix python2 build
Date: Tue, 30 Oct 2018 13:41:39 +0000
Message-ID: <49458.rc229309248@nixpkgs.nixlore.dev>
In-Reply-To: <49458.patch.d488ded1e072@nixpkgs.nixlore.dev>
References: <49458@nixpkgs.nixlore.dev> <49458.patch.d488ded1e072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49458#discussion_r229309248
X-GitHub-Login: FRidh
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

pyTestArgs is not a valid argument for `buildPythonPackage`. Use a let expression instead.
