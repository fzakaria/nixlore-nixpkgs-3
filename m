From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scilab-bin: init at 5.5.2
Date: Fri, 28 Aug 2015 17:52:16 +0000
Message-ID: <9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9499
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does Nixpkgs feel about binary packages?  Here's a derivation for the binary version of Scilab 5.5.2.  A built-from-source Scilab 5 package looks to be a lot more work, and some dependencies are missing from Nixpkgs, but the binary version with bundled dependencies works.

I've been using this on x86_64 with this commit applied on top of my current nix-channel commit (bb79e19) with only a trivial change (`stdenv.gcc.gcc` became `stdenv.cc.cc` on master), and have had no problems with Scilab.  I haven't tested on 32-bit.  I tried to build on top of master, but got this error.  Is this a problem with the package, or a problem with mixing master and stable?

```
~/nix/nixpkgs.git $ nix-build . -A scilab-bin
these derivations will be built:
  /nix/store/mm7r1bm6lhjwr03rrvpsljgrsdkhljk0-scilab-bin-5.5.2.drv
building path(s) ‘/nix/store/0lkjr88x086vb180xw0bzmbwc7cg32sr-scilab-bin-5.5.2’
unpacking sources
unpacking source archive /nix/store/1a5sn050100ndgqzyda9snrcpl7nynzg-scilab-5.5.2.bin.linux-x86_64.tar.gz
source root is scilab-5.5.2
post-installation fixup
cat: /nix-support/dynamic-linker: No such file or directory
stat: No such file or directory
builder for ‘/nix/store/mm7r1bm6lhjwr03rrvpsljgrsdkhljk0-scilab-bin-5.5.2.drv’ failed with exit code 1
error: build of ‘/nix/store/mm7r1bm6lhjwr03rrvpsljgrsdkhljk0-scilab-bin-5.5.2.drv’ failed
```

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9499
base-commit: 8a1e7cd556f34ef0f8c0b2e5b73afe72264097d4
