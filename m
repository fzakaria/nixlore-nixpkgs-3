From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Tue, 23 May 2017 12:32:53 +0000
Message-ID: <25985.c303383159@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303383159
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar interesting. I didn't try the user site-packages, but instead modified the global `sitecustomize.py`.

So having the following in the user or system `sitecustomize.py` works:
```
import sys
import os

def argv_setter_hook(path):
    try:
        argv = sys.argv
    except AttributeError:
        pass
    else:
        argv[0] = os.environ.get('NIX_PROGRAM_NAME', argv[0])
    raise ImportError # let the real import machinery do its work

sys.path_hooks[:0] = [argv_setter_hook]
```

Putting this together with the code from 4ee6ee37600c61df53aa7c51458ebdd13d40f3c7 doesn't work. However, if I remove 4ee6ee37600c61df53aa7c51458ebdd13d40f3c7 then this does work.
