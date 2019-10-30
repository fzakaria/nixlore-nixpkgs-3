From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2 and libxslt: build against python3 by default
Date: Wed, 30 Oct 2019 23:22:41 +0000
Message-ID: <63174.c548153359@nixpkgs.nixlore.dev>
In-Reply-To: <63174@nixpkgs.nixlore.dev>
References: <63174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63174#issuecomment-548153359
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change, I get this error:
```
$ nix-shell -p shared-mime-info -I nixpkgs=.
...
Traceback (most recent call last):
  File "/nix/store/b2cms2q9bmrhp1as93m8vbkjq9r6zn5y-itstool-2.0.2/bin/itstool", line 1545, in <module>
    out = file(opts.output, 'w')
NameError: name 'file' is not defined
make[2]: *** [Makefile:1179: freedesktop.org.xml] Error 1
make[2]: Leaving directory '/build/shared-mime-info-1.13.1'
make[1]: *** [Makefile:731: all-recursive] Error 1
make[1]: Leaving directory '/build/shared-mime-info-1.13.1'
make: *** [Makefile:455: all] Error 2
builder for '/nix/store/40rwsy7q9hbiqhgi5ck5kibmirmywv8k-shared-mime-info-1.13.1.drv' failed with exit code 2
error: build of '/nix/store/40rwsy7q9hbiqhgi5ck5kibmirmywv8k-shared-mime-info-1.13.1.drv' failed
```
I notice this error when I try to run any NixOS test, such as `nix-build nixos/tests/login.nix`.

Reverting 8d926467be6438fd88b19b38389ad1fdfc472f4d or makes the error go away, as does dropping itstool back to python2 as in #72335.

[itstool says it does not support Python 3 until version 2.0.3](http://itstool.org/download.html), but bumping its version isn't straightforward because [itstool/default.nix says 2.0.3+ breaks the build of gnome3.gnome-desktop](https://github.com/NixOS/nixpkgs/blob/8d926467be6438fd88b19b38389ad1fdfc472f4d/pkgs/development/tools/misc/itstool/default.nix).
