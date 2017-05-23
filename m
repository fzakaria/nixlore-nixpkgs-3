From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Tue, 23 May 2017 12:07:47 +0000
Message-ID: <25985.c303377727@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303377727
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I succeeded doing this with the code provided in the mailing list;

```
import sys

edit_done = False
def argv_setter_hook(path):
    global edit_done
    if edit_done:
        return
    try:
        argv = sys.argv
    except AttributeError:
        pass
    else:
        print("Success!")
        argv.append("/foo/bar")
        edit_done = True
    raise ImportError # let the real import machinery do its work

sys.path_hooks[:0] = [argv_setter_hook]
```

I placed this into `~/.local/lib/python3.5/site-packages` and voila:

```
 ~  python3 
Python 3.5.3 (default, Jan 17 2017, 07:57:56) 
[GCC 5.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
Success!
>>> import sys
>>> sys.argv
['', '/foo/bar']
>>> 
```

Maybe when it's called from home directory `sys.argv` is already set up somehow?...
