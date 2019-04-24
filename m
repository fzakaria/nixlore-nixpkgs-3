From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow overriding strictDeps
Date: Wed, 24 Apr 2019 20:21:47 +0000
Message-ID: <60178.rc278301647@nixpkgs.nixlore.dev>
In-Reply-To: <60178.patch.83914f2c562a@nixpkgs.nixlore.dev>
References: <60178@nixpkgs.nixlore.dev> <60178.patch.83914f2c562a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60178#discussion_r278301647
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -87,9 +90,6 @@ let self = toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attr
>    # Propagate python and setuptools. We should stop propagating setuptools.
>    propagatedBuildInputs = propagatedBuildInputs ++ [ python setuptools ];
>  
> -  # Enabled to detect some (native)BuildInputs mistakes
> -  strictDeps = true;

You still need inherit here for the default to propagate. "attrs" doesn't have defaults iirc
