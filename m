From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for setupPyDistFlags
Date: Sat, 13 Jul 2019 11:21:07 +0000
Message-ID: <64682.rc303201993@nixpkgs.nixlore.dev>
In-Reply-To: <64682.rc303200634@nixpkgs.nixlore.dev>
References: <64682@nixpkgs.nixlore.dev> <64682.rc303200634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64682#discussion_r303201993
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
> @@ -19,13 +21,16 @@ let
> [...]
>  in attrs // {
>    # we copy nix_run_setup over so it's executed relative to the root of the source
>    # many project make that assumption
>    buildPhase = attrs.buildPhase or ''
>      runHook preBuild
>      cp ${setuppy} nix_run_setup
> -    ${python.pythonForBuild.interpreter} nix_run_setup ${lib.optionalString (setupPyBuildFlags != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlags))} bdist_wheel
> +    ${python.pythonForBuild.interpreter} nix_run_setup ${setupPyDistFlagsString} ${setupPyBuildExtString} bdist_wheel

Yes, `setup.py` is distutils/setuptools and these options come from the `setup` function.
