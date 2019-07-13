From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for setupPyDistFlags
Date: Sat, 13 Jul 2019 11:09:37 +0000
Message-ID: <64682.rc303201637@nixpkgs.nixlore.dev>
In-Reply-To: <64682.patch.0a92960bdd47@nixpkgs.nixlore.dev>
References: <64682@nixpkgs.nixlore.dev> <64682.patch.0a92960bdd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64682#discussion_r303201637
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-pyproject.nix b/pkgs/development/interpreters/python/build-python-package-pyproject.nix
> @@ -5,24 +5,27 @@
> [...]
>  , preShellHook ? ""
>  # Execute after shell hook
>  , postShellHook ? ""
>  , ... } @ attrs:
>  
>  let
> +  installOptions = lib.concatMapStringsSep " " (option: "--install-option ${option}") setupPyDistFlags;
>    options = lib.concatMapStringsSep " " (option: "--global-option ${option}") setupPyBuildFlags;

Also if we rename `setupPyDistFlags` option to pass global flags instead we also need to add them to `options` here as `--global-option`s instead of `--install-option`s.
