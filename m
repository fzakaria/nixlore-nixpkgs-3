From: "davidweichiang" <davidweichiang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3+tkinter doesn't work on Darwin
Date: Wed, 14 Aug 2019 21:19:17 +0000
Message-ID: <66647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66647
X-GitHub-Login: davidweichiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When installing Python 3.7 with tkinter, I see errors very similar to #10667:
```
installing 'python3-3.7.4-env'
these derivations will be built:
  /nix/store/5yf8m1a6j3m2xkr37jyx35ygwdg8lph3-python3.7-tkinter-3.7.4.drv
  /nix/store/xf3h0c0c7v90ydf0asmm7iz92sd02f0q-python3-3.7.4-env.drv
building '/nix/store/5yf8m1a6j3m2xkr37jyx35ygwdg8lph3-python3.7-tkinter-3.7.4.drv'...
unpacking sources
unpacking source archive /nix/store/ip08xnmyibpr2yah14bdp7gz58kkasfv-python3-3.7.4
source root is python3-3.7.4
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file python3-3.7.4/share/man/man1/python3.7.1.gz
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
mv: missing destination file operand after '/nix/store/9nidl21s0m4bfp6lmdahcjkm1c5625mk-python3.7-tkinter-3.7.4/lib/python3.7/site-packages/'
Try 'mv --help' for more information.
builder for '/nix/store/5yf8m1a6j3m2xkr37jyx35ygwdg8lph3-python3.7-tkinter-3.7.4.drv' failed with exit code 1
cannot build derivation '/nix/store/xf3h0c0c7v90ydf0asmm7iz92sd02f0q-python3-3.7.4-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xf3h0c0c7v90ydf0asmm7iz92sd02f0q-python3-3.7.4-env.drv' failed
```
It's because Python doesn't have a `_tkinter` module, so the wildcard in the `mv` command doesn't match anything. In the logs for building Python's `_tkinter` extension, I see:
```
ld: framework not found Tcl
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
```
The patch in #37141 seems not to have been copied to 3.7 and 3.8, and I'm not sure, but even the patches for <=3.6 seem not to be used since the expressions for different versions were merged (https://github.com/NixOS/nixpkgs/commit/efbe87f3ef769aac5e95512609b4759a43109307).

**To Reproduce**
```
with import <nixpkgs> {};
python37.withPackages (ps: with ps; [ tkinter ])
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(david): `"nixpkgs-19.03pre173296.1a6eb467717"`
 - nixpkgs: `/Users/david/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66647
