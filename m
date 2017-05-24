From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Wed, 24 May 2017 14:09:04 +0000
Message-ID: <25985.c303735136@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303735136
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5. script sometimes runs something from the same path and sometimes imports it -- ...why would one do that? Either way we'll need patching then.

Yea, that's the really messy case. Luckily you won't find these in `/bin` though.

But now the case where I think this might break:
1. a wrapped script calls another, unwrapped, script. In this case the unwrapped script will update its `sys.argv[0]` to the `NIX_PROGRAM_NAME` that was included for its parent process. How do we prevent that from happening? The parent therefore has to unset `NIX_PROGRAM_NAME`.

Unsetting is supported, we just need to test whether it works for us.

> If the platform supports the unsetenv() function, you can delete items in this mapping to unset environment variables. unsetenv() will be called automatically when an item is deleted from os.environ, and when one of the pop() or clear() methods is called.

https://docs.python.org/2.7/library/os.html#os.environ
https://docs.python.org/3.5/library/os.html#os.environ
