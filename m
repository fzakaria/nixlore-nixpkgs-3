From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Tue, 23 May 2017 07:49:40 +0000
Message-ID: <25985.c303317891@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303317891
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I checked out `sys.path_hook`. Unfortunately that's not going to work either.

See the following code
```
import sys

def argv_setter_hook(path):
    import imp
    sys = imp.reload(sys)
    sys.argv[0] = os.environ.get('NIX_PROGRAM_NAME', sys.argv[0])
    raise ImportError # let the real import machinery do its work

sys.path_hooks[:0] = [argv_setter_hook]
```
Because `sys` doesn't yet have `sys.argv` we need to reload it in the hook. However, when we try to reload it we get an infinite recursion, I think because the hook is called whenever a module is imported.

Moving `import imp` and `import sys` entirely out of the hook results in a `UnboundLocalError: local variable 'sys' referenced before assignment`, which is quite funny because considering scope, `sys` would normally have to be available inside the hook. I guess Python still acts a bit different at this point :smile: 

Therefore, if imports outside the hook are not considered, then I might as well just import `sys` there again. Unfortunately, I still got the same version of `sys` which doesn't yet have `argv`. So, I tried again using `imp.reload`
```
def argv_setter_hook(path):
    import sys
    import imp
    sys = imp.reload(sys)
    sys.argv[0] = os.environ.get('NIX_PROGRAM_NAME', sys.argv[0])
    raise ImportError # let the real import machinery do its work

sys.path_hooks[:0] = [argv_setter_hook]
```
but that resulted in a stack overflow.

It seems we'll be stuck with our `magicalSedExpression` for a bit longer.
