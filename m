From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils: Build failure
Date: Fri, 28 Feb 2014 16:04:40 +0000
Message-ID: <1853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1853
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using commit efb18d9aa5b82414b39668afdd9d975e2906ac3a, I've experienced this build failure in coreutils recently:

```
q[pbuilding man/sha1sum.1
  GEN    man/runcon.1
[q[pbuilding man/sha224sum.1
  GEN    man/seq.1
[q[pbuilding man/sha256sum.1
  GEN    man/sha1sum.1
[q[pbuilding man/sha384sum.1
  GEN    man/sha224sum.1
[q[pbuilding man/sha512sum.1
  GEN    man/sha256sum.1
help2man: can't get '--help' info from man/sha256sum.td/sha256sum
make[2]: *** [man/sha256sum.1] Error 127
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-0/coreutils-8.21'
[q[qmake[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-0/coreutils-8.21'
[qmake: *** [all] Error 2
make: INTERNAL: Exiting with 13 jobserver tokens available; should be 12!
[q[qbuilder for `/nix/store/jrc6a1j7dz4yf4761ffhnl7w54h7i0rq-coreutils-8.21.drv' failed with exit code 2
error: build of `/nix/store/jrc6a1j7dz4yf4761ffhnl7w54h7i0rq-coreutils-8.21.drv' failed
```

This seems to be the same issue as @vcunat's commit 34a7256820fe8c504ff519377c8ab2a9ac068ebb tried to solve. So it seems that the issue is not completely fixed yet...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1853
