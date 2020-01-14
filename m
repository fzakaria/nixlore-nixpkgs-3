From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.venvShellHook: init
Date: Tue, 14 Jan 2020 08:20:08 +0000
Message-ID: <77644.rc366200806@nixpkgs.nixlore.dev>
In-Reply-To: <77644.patch.36a63cb8830c@nixpkgs.nixlore.dev>
References: <77644@nixpkgs.nixlore.dev> <77644.patch.36a63cb8830c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77644#discussion_r366200806
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -109,6 +109,14 @@ in rec {
>        };
>      } ./setuptools-check-hook.sh) {};
>  
> +  venvShellHook = callPackage ({ }:

`venv` has only been introduced in python 3.3, so maybe we should to something like `venvShellHook = disabledIf (! pythonAtLeast "3.3")` if we don't want to "automagically" support `virtualenv` for python 2.
