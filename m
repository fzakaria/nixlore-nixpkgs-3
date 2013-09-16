From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 14:01:07 +0000
Message-ID: <967.c24511673@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24511673
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error trying to build the patched `bup` expression

```
[...]
Initialized empty Git repository in /tmp/nix-build-bup-0.25-rc1-107-g96c6fa2.drv-0/git-export/graft-points.tmp/bup/
! t/test.sh:452  bup init                                           ok
! t/test.sh:454  bup random 8k                                      ok
! t/test.sh:455  bup random 8k                                      ok
! t/test.sh:456  bup index -u graft-points.tmp/src                  ok
! t/test.sh:457  bup save --strip-path graft-points.tmp/foo -n foo graft-points.tmp/src/x ok
Linux chattr: [Errno 25] Inappropriate ioctl for device: 'tmp'        
Linux chattr: [Errno 25] Inappropriate ioctl for device: '.'          
WARNING: 2 errors encountered while restoring.
! t/test.sh:458  bup restore -C graft-points.tmp/restore /foo/latest FAILED

! t/test.sh:460  NOT()                                              FAILED
 0.936s ok

make[1]: *** [runtests-cmdline] Error 1
make[1]: Leaving directory `/tmp/nix-build-bup-0.25-rc1-107-g96c6fa2.drv-0/git-export'

! Program returned non-zero exit code (2)                           FAILED
WvTest: 2606 tests, 2 failures, total time 57.410s.

WvTest result code: 2
make: *** [test] Error 2
builder for `/nix/store/m59xsmczhfffa15d3ihfw9wx2lp2r1w2-bup-0.25-rc1-107-g96c6fa2.drv' failed with exit code 2
error: build of `/nix/store/m59xsmczhfffa15d3ihfw9wx2lp2r1w2-bup-0.25-rc1-107-g96c6fa2.drv' failed
```
