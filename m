From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: tests on macos fail
Date: Fri, 11 Oct 2019 20:57:16 +0000
Message-ID: <70994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70994
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently, `bazel.tests` fails (only on macOS):

```
src/main/tools/process-wrapper-legacy.cc:58: "execvp(external/local_config_cc/cc_wrapper.sh, ...)": No such file or directory
INFO: Elapsed time: 3,476s, Critical Path: 0,06s
INFO: 0 processes.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
builder for '/nix/store/lzii536cvmaix1bnavmwwn5liha3vjl8-bazel-test-cpp.drv' failed with exit code 1
```

This was uncovered in https://github.com/NixOS/nixpkgs/pull/66723 and https://github.com/NixOS/nixpkgs/pull/69252, but seems to have been the case already earlier.

**To Reproduce**
Steps to reproduce the behavior:
`nix-build -A bazel.tests` on `x86_64-darwin`.


cc @kalbasit @uri-canva

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70994
