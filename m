From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 26 Apr 2018 17:09:58 +0000
Message-ID: <38822.c384717811@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-384717811
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like `getent` can't be built on musl either--due to `xinstall` needing `<fts.h>` via mtree headers. Hrmm.
```console
$ nix build -f . --arg localSystem '{config="x86_64-unknown-linux-musl";}' netbsd.install
error: build of '/nix/store/m11yvas0hcxzwsgpnzqxqv2lp3ri0xcl-xinstall-netbsd-7.1.2.drv' on 'ssh://wdietz2@presto' failed: builder for '/nix/store/m11yvas0hcxzwsgpnzqxqv2lp3ri0xcl-xinstall-netbsd-7.1.2.drv' failed with exit code 1
builder for '/nix/store/m11yvas0hcxzwsgpnzqxqv2lp3ri0xcl-xinstall-netbsd-7.1.2.drv' failed with exit code 1; last 10 log lines:
  In file included from /build/cvs-export/usr.sbin/mtree/getid.c:81:0:
  /build/cvs-export/usr.sbin/mtree/extern.h:43:10: fatal error: fts.h: No such file or directory
   #include <fts.h>
            ^~~~~~~
  compilation terminated.
  *** Error code 1
  
  Stop.
  make: stopped in /build/cvs-export/usr.bin/xinstall
  builder for '/nix/store/m11yvas0hcxzwsgpnzqxqv2lp3ri0xcl-xinstall-netbsd-7.1.2.drv' failed with exit code 1
[0 built (1 failed)]
error: build of '/nix/store/m11yvas0hcxzwsgpnzqxqv2lp3ri0xcl-xinstall-netbsd-7.1.2.drv' failed
```
If you want to poke at it, the above command should work as a template for testing...
