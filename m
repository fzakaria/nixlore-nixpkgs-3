From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 26 Apr 2018 18:20:37 +0000
Message-ID: <38822.c384740791@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-384740791
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks! This looks better, here's what I found:

```console
$ h exit code 1
builder for '/nix/store/702rd74gxcj138hqcxj2ss6c54slkq9k-getent-netbsd-7.1.2.drv' failed with exit code 1; last 10 log lines:
  install  -l h -r  -m 444  /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/share/man/html1/getent.html /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/share/man/html1/getcap.html
  echo '#  ' "install " /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getcap;  echo "install  -l h -r  -o root  -g wheel  -m 555  /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getent /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getcap" &&  install  -l h -r  -o root  -g wheel  -m 555  /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getent /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getcap
  #   install  /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getcap
  install  -l h -r  -o root  -g wheel  -m 555  /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getent /nix/store/h2h1lxhnppz2vniijclidpzv5skxic24-getent-netbsd-7.1.2/bin/getcap
  install: unknown group wheel
  *** Error code 1
  
  Stop.
  make: stopped in /build/cvs-export/usr.bin/getent
  builder for '/nix/store/702rd74gxcj138hqcxj2ss6c54slkq9k-getent-netbsd-7.1.2.drv' failed with exit code 1
[0 built (1 failed), 3 copied (3.0 MiB), 0.8 MiB DL]
error: build of '/nix/store/702rd74gxcj138hqcxj2ss6c54slkq9k-getent-netbsd-7.1.2.drv' failed
```

But `netbsd.install` builds now!

Also looking at the "compat" headers I'm not sure it's a good idea to propagate them-- or at least there are many more headers there than I think one might expect in order to use `fts.h` :3, and would probably require some extensive testing to ensure they're not problematic in some way.

More actionable feedback is that the compat headers seem to have references to /build--haha they try to do something like `#include  "/build/asdfadsf/..."` which is probably no good :).
