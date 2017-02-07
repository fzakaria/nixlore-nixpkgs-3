From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 07 Feb 2017 16:25:00 +0000
Message-ID: <17749.c278052325@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-278052325
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we add the following to scripts
```
preamble = ''
          import sys
          import site
          import functools
          sys.argv[0] = '"'$(readlink -f "$f")'"'
          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo())
        '';
```
and we also create a wrapper. I don't think we should do both. In case of Python code, we should add this code, and in the case of a non-Python program, we should create a wrapper.

The wrappers can be problematic, e.g. when the program that is wrapped calls itself using `python program args` instead of `./program args`.

I would like to make the following change:
1. in case of Python code, we patch the shebang and optionally add the preamble. Python applications will be able to find the modules they require if the preamble is added. They can find the interpreter because we patched the shebang, but they cannot find additional scripts provided by the application or dependencies because they're not on `PATH`. In the long run we might want to get rid of the preamble.
2. we do not create wrappers in Python package derivations, but, a bit like with KDE, we have a `${name}-${version}-wrapped`. Here we use either the wrappers as we have now, or my `buildEnv` approach. Any manual wrapping would also be done here in the `fixupPhase`. We add `wrapped` and `unwrapped` attributes.

Important is that `${name}-${version}-wrapped` doesn't set `pythonPath` so its `site-packages` isn't added by the setup-hook.
