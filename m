From: "dgarzon" <dgarzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel-watcher 0.9.0 broken in macOS
Date: Mon, 18 Feb 2019 09:50:39 +0000
Message-ID: <55991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55991
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

By looking at: https://hydra.nixos.org/job/nixpkgs/trunk/bazel-watcher.x86_64-darwin, it seems `bazel-watcher` has never worked on `macOS`. It seems as if the derivation cannot find the standard header files when building. @uri-canva @kalbasit any ideas how to get this working?

### Steps to reproduce
```
❯ nix-build -E "import <nixpkgs> {}" -A pkgs.bazel-watcher
```
```
In file included from external/com_google_protobuf/src/google/protobuf/stubs/stringpiece.cc:30:
external/com_google_protobuf/src/google/protobuf/stubs/stringpiece.h:147:10: fatal error: 'iosfwd' file not found
#include <iosfwd>
         ^~~~~~~~
1 error generated.
Target //ibazel:ibazel failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 12.723s, Critical Path: 1.39s
INFO: 8 processes: 8 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
builder for '/nix/store/8dg74gn93va1s624akkfyfmyinwsmj3i-bazel-watcher-0.9.0.drv' failed with exit code 1
```
## Technical details
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(danielgarzon): `"nixos-19.03pre169108.36f31600749, nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/Users/danielgarzon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55991
