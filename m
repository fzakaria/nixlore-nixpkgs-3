From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Mon, 28 Sep 2015 06:06:02 +0000
Message-ID: <10091.c143647465@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-143647465
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I can also add that to `/etc/nix/nix.conf`.

Now I get

```
  File "/nix/store/r496jzl2j8y5zwf0wpfnb4ych865cdss-python-2.7.10/lib/python2.7/multiprocessing/synchronize.py", line 75, in __init__
    sl = self._semlock = _multiprocessing.SemLock(kind, value, maxvalue)
OSError: [Errno 1] Operation not permitted
builder for ‘/nix/store/7lcgphrkmi6cmdcy9wg2imwqjnl9ivxs-http-parser-2.5.0.drv’ failed with exit code 1
```

And the following sandbox violation is logged:

```
28.9.2015 9.04.10,000 kernel[0]: Sandbox: python2.7(86945) deny ipc-posix-sem /mp86945-0
```

Is this no go with sandbox enabled?
