From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Wed, 02 Jan 2019 20:22:04 +0000
Message-ID: <53123.rc244843474@nixpkgs.nixlore.dev>
In-Reply-To: <53123.rc244841620@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.rc244841620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244843474
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
> @@ -26,13 +26,13 @@ in attrs // {
>    buildPhase = attrs.buildPhase or ''
>      runHook preBuild
>      cp ${setuppy} nix_run_setup
> -    ${python.interpreter} nix_run_setup ${lib.optionalString (setupPyBuildFlags != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlags))} bdist_wheel
> +    ${python.crossPython.interpreter} nix_run_setup ${lib.optionalString (setupPyBuildFlags != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlags))} bdist_wheel

Not sure how to consider the sliding window here. We need to have a reference to the `buildPackages` version, otherwise it gets very messy.
