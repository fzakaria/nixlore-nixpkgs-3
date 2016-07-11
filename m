From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Point tipdir to path in $out (please backport to 16.03)
Date: Mon, 11 Jul 2016 13:57:32 +0000
Message-ID: <16818.c231741831@nixpkgs.nixlore.dev>
In-Reply-To: <16818@nixpkgs.nixlore.dev>
References: <16818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16818#issuecomment-231741831
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which perf is this? I thought linuxPackages.perf was "perf", but that attribute is unaffected by this change. Oh, nox-review shows that it's "perf-tools". But it fails to build with this PR applied (on top of master ecc26d7a40747204ec0be45c6e051bfef605333c):

```
$ nix-build -A perf-tools
these derivations will be built:
  /nix/store/sscmpcgi6a3sapsk9j99fxanc7qk79vq-perf-tools-20160418.drv
building path(s) ‘/nix/store/gdr2hfia96rvid1310wl0v2yik8xp1r1-perf-tools-20160418’
unpacking sources
unpacking source archive /nix/store/5ybbkm93jv5vzlk8x11zxlaf8z2pqf0c-perf-tools-5a511f5f775cfbc0569e6039435361cecd22dd86-src
source root is perf-tools-5a511f5f775cfbc0569e6039435361cecd22dd86-src
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/3p2j46p81xx28g1bpc9zr70dml9xb877-bash-4.3-p42/bin/bash tipdir=$out/share/doc/perf-tip   
make: *** No targets specified and no makefile found.  Stop.
builder for ‘/nix/store/sscmpcgi6a3sapsk9j99fxanc7qk79vq-perf-tools-20160418.drv’ failed with exit code 2
error: build of ‘/nix/store/sscmpcgi6a3sapsk9j99fxanc7qk79vq-perf-tools-20160418.drv’ failed
```

EDIT: Add full build log.
