From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qtile window manager - http://www.qtile.org/
Date: Fri, 24 Jul 2015 13:14:11 +0000
Message-ID: <8741.c124516142@nixpkgs.nixlore.dev>
In-Reply-To: <8741@nixpkgs.nixlore.dev>
References: <8741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8741#issuecomment-124516142
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some can help me with one problem?
There's a restart command in qtile to changing its config in action hooks.
It execute `sys.executable` https://github.com/qtile/qtile/blob/develop/libqtile/manager.py#L1304
But when it tries to do this from nix installation, there's a python error:

```
/nix/store/8lzdi1wbgyxbibsc04lnykc5rpfyr87p-python-2.7.10/bin/python2.7: can't open file '.qtile-wrapped': [Errno 2] No such file or directory
```

Looks like that `sys.executable` can't find `qtile` installation :(
Does anyone know how can I fix that?
