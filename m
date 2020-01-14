From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.venvShellHook: init
Date: Tue, 14 Jan 2020 08:21:40 +0000
Message-ID: <77644.rc366201460@nixpkgs.nixlore.dev>
In-Reply-To: <77644.patch.36a63cb8830c@nixpkgs.nixlore.dev>
References: <77644@nixpkgs.nixlore.dev> <77644.patch.36a63cb8830c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77644#discussion_r366201460
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -833,6 +833,7 @@ used in `buildPythonPackage`.
>  - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
>  - `setuptoolsBuildHook` to build a wheel using `setuptools`.
>  - `setuptoolsCheckHook` to run tests with `python setup.py test`.
> +- `virtualenvShellHook` to source a `virtualenv` at the `venvDir` location. A `virtualenv` is created if it does not yet exist.

Typo in the hook name, should be `venvShellHook`.
Further I think we should stick to using the term `venv` here to avoid ambiguity (at least if we don't support both) - while having the same goals `venv` and `virtualenv` are two separate things with possibly slightly different behaviors.
