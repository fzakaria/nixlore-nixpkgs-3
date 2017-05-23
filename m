From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Tue, 23 May 2017 12:57:16 +0000
Message-ID: <25985.c303389305@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303389305
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, success!

```
import sys

def argv_setter_hook(path):
    if hasattr(sys, 'argv'):
        # Remove this hook
        sys.path_hooks.remove(argv_setter_hook) 

        import os
        import functools
        import site

        sys.argv[0] = os.environ.get('NIX_PROGRAM_NAME', sys.argv[0])
        paths = os.environ.get('NIX_PYTHONPATH', '').split(':')
        functools.reduce(lambda k, p: site.addsitedir(p, k), paths, site._init_pathinfo())

    raise ImportError # Let the real import machinery do its work

sys.path_hooks[:0] = [argv_setter_hook]
```

Notice how infinite recursion is avoided by removing the hook after `argv` is found.
