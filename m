From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS: evaluation of static python derivation causes infinite recursion
Date: Tue, 10 Sep 2019 02:27:28 +0000
Message-ID: <68393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68393
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot evaluate the `C_INCLUDE_PATH` attribute of the python package when building using the `pkgsStatic` package set on macOS (Darwin).

**To Reproduce**
```bash
$ nix build -f '<nixpkgs>' pkgsStatic.python --show-trace
```
```
error: while evaluating the attribute 'C_INCLUDE_PATH' of the derivation 'python-2.7.16' at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:190:11:
while evaluating the attribute 'C_INCLUDE_PATH' at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/pkgs/development/interpreters/python/cpython/2.7/default.nix:182:5:
while evaluating 'makeSearchPathOutput' at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/lib/strings.nix:142:5, called from /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/pkgs/development/interpreters/python/cpython/2.7/default.nix:182:22:
while evaluating 'makeSearchPath' at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/lib/strings.nix:122:5, called from /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/lib/strings.nix:142:11:
while evaluating anonymous function at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/lib/strings.nix:123:32, called from undefined position:
while evaluating the attribute 'CFLAGS' of the derivation 'swift-corefoundation' at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix:14:3:
while evaluating the attribute 'buildInputs' of the derivation 'libxml2-2.9.9' at /nix/store/3a8c5bm3ar9mlv113ssiby9fxj3i7vj0-nixpkgs-19.03pre173425.cb2deeacdb8/nixpkgs/pkgs/development/libraries/libxml2/default.nix:13:3:
infinite recursion encountered, at undefined position
```
**Expected behavior**
No infinite recursion error message

**Metadata**
```bash
$ nix run -f '<nixpkgs>' nix-info -c nix-info -m
[2 copied (0.0 MiB), 0.0 MiB DL]
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(considerate): `"nixpkgs-19.03pre173425.cb2deeacdb8, nixpkgs-unstable-19.09pre191265.c4adeddb5f8"`
 - nixpkgs: `/Users/considerate/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
- python27
- python37
attribute:
# a list of nixos modules affected by the problem
- C_INCLUDE_PATH
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68393
