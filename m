From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Mon, 04 Feb 2019 22:15:58 +0000
Message-ID: <55149.c460435010@nixpkgs.nixlore.dev>
In-Reply-To: <55149@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#issuecomment-460435010
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on a random python file, it is broken and requires patching for the Jedi language server.
```
Starting Jedi Python language engine.
Error: Traceback (most recent call last):
  File "/nix/store/1xxi7wv4ih13qa49zf9wjr9hddhrs53h-vscode-insiders-extension-ms-python-python-2019.1.0/share/vscode-insiders/extensions/ms-python.python/pythonFiles/sortImports.py", line 11, in <module>
    import isort.main
  File "/nix/store/1xxi7wv4ih13qa49zf9wjr9hddhrs53h-vscode-insiders-extension-ms-python-python-2019.1.0/share/vscode-insiders/extensions/ms-python.python/pythonFiles/lib/python/isort/main.py", line 31, in <module>
    import setuptools
ModuleNotFoundError: No module named 'setuptools'
```
