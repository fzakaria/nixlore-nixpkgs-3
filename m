From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: C++ binary compiled with -m32 doesn't run outside build environment
Date: Tue, 01 Oct 2019 14:04:07 +0000
Message-ID: <70179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70179
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
C++ code compiled on x86-64 with -m32 flag (in multiStdenv) runs in the build environment but not when installed. C code (with -m32 flag) on the other hand does run in both environments.

**To Reproduce**
Steps to reproduce the behavior:
1. Create `mwe.nix`

~~~
with import <nixpkgs> {};

multiStdenv.mkDerivation {
  name = "mwe";
  unpackPhase = "true";
  buildPhase =
    ''
      mkdir logs
      echo "int main() {}" > tst.cc
      $CXX -m32 -o tst-cxx tst.cc &> logs/cxx.txt
      $CC -m32 -o tst-cc tst.cc &> logs/cc.txt
    '';
  checkPhase =
    ''(
      set -ex
      ./tst-cc
      ./tst-cxx
      )
    '';
  doCheck = true;
  installPhase =
    ''
      mkdir -p $out/
      cp tst-* $out/
      cp -r logs $out/
    '';
}
~~~

2. Build with `nix-build mwe.nix` (same issue when adding `-I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09-beta.tar.gz`). Output:

    ~~~
   these derivations will be built:
     /nix/store/1b7pfm9znmrnjcyk78d8083kghxpxlql-mwe.drv
   building '/nix/store/1b7pfm9znmrnjcyk78d8083kghxpxlql-mwe.drv'...
   unpacking sources
   patching sources
   configuring
   no configure script, doing nothing
   building
   running tests
   ++ ./tst-cc
   ++ ./tst-cxx
   installing
   post-installation fixup
   shrinking RPATHs of ELF executables and libraries in /nix/store/8cjp4a90w6mxb2f0wx44cwk0rfkah3rw-mwe
   shrinking /nix/store/8cjp4a90w6mxb2f0wx44cwk0rfkah3rw-mwe/tst-cc
   shrinking /nix/store/8cjp4a90w6mxb2f0wx44cwk0rfkah3rw-mwe/tst-cxx
   strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
   patching script interpreter paths in /nix/store/8cjp4a90w6mxb2f0wx44cwk0rfkah3rw-mwe
   checking for references to /build/ in /nix/store/8cjp4a90w6mxb2f0wx44cwk0rfkah3rw-mwe...
   /nix/store/8cjp4a90w6mxb2f0wx44cwk0rfkah3rw-mwe
    ~~~~

3. Run `(set -x; ./result/tst-cc; ./result/tst-cxx )`. Output:

    ~~~
    + ./result/tst-cc
    + ./result/tst-cxx
    ./result/tst-cxx: error while loading shared libraries: libstdc++.so.6: wrong ELF class: ELFCLASS64
    ~~~

**Expected behavior**
Successful build and run of the two executables.

**Additional context**
This is a Minimal Working Example, the issue arises for me with a large codebase which must be compiled with `-m32`

**Metadata**
Result of `nix run nixpkgs.nix-info -c nix-info -m`:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.14, NixOS, 19.03.173481.8a30e242181 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(musteresel): `""`
 - channels(root): `"nixos-19.03.173481.8a30e242181"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70179
