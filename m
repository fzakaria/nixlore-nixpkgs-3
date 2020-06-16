From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unreproducible_python3.7_binaries_refer_to_/build/pip-unpac?= =?utf-8?q?ked-wheel-=E2=80=8Bj79n=5F99h?=
Date: Tue, 16 Jun 2020 13:53:27 +0000
Message-ID: <81441.c644780817@nixpkgs.nixlore.dev>
In-Reply-To: <81441@nixpkgs.nixlore.dev>
References: <81441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81441#issuecomment-644780817
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `python3Packages.invoke`.

This package [includes vendored YAML packages for both Python 2 and 3](https://github.com/pyinvoke/invoke/tree/master/invoke/vendor), and ignores the unwanted one at build time. But the `find` in [pythonRecompileBytecodePhase](https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh) tries to compile it all, and hits syntax errors for the Python2 code.

Edit: obviously a `dontUsePythonRecompileBytecode = true` in that package works. But I don't know whether this is the preferred workaround.
