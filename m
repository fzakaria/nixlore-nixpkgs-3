From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel-watcher is broken
Date: Thu, 27 Jun 2019 00:50:27 +0000
Message-ID: <63838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63838
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't build bazel-watcher on the latest master

### Steps to reproduce

Shell session
```sh-session
 λ  nix run -f https://github.com/kalbasit/nur-packages/archive/master.tar.gz nix-verify -c nix-verify -I nixpkgs=`pwd` -A bazel-watcher
$ exec env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -I nixpkgs=/yl/code/opensource/base/src/github.com/NixOS/nixpkgs -A bazel-watcher
these derivations will be built:
  /nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv
building '/nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv' on 'ssh://builder@13.56.251.157'...
unpacking sources
unpacking source archive /nix/store/6waa28r78jwaarcbwh14vd2i8lzgrnhl-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
patching script interpreter paths in .
./release/release.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x6b81sfmbmkmcyqp2rmk6jgsmzvyrjj0-bash-4.4-p23/bin/bash"
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
Loading:
Loading: 0 packages loaded
INFO: Call stack for the definition of repository 'com_github_bazelbuild_bazel_integration_testing' which is a http_archive (rule definition at /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:237:16):
 - /build/source/WORKSPACE:17:1
ERROR: An error occurred during the fetch of repository 'com_github_bazelbuild_bazel_integration_testing':
   java.io.IOException: Error downloading [https://github.com/bazelbuild/bazel-integration-testing/archive/83c0657f503f382f12bcd2ce3736a72196ef5e5e.tar.gz] to /build/output/external/com_github_bazelbuild_bazel_integration_testing/83c0657f503f382f12bcd2ce3736a72196ef5e5e.tar.gz: Unknown host: github.com
ERROR: error loading package '': Encountered error while reading extension file 'tools/repositories.bzl': no such package '@com_github_bazelbuild_bazel_integration_testing//tools': java.io.IOException: Error downloading [https://github.com/bazelbuild/bazel-integration-testing/archive/83c0657f503f382f12bcd2ce3736a72196ef5e5e.tar.gz] to /build/output/external/com_github_bazelbuild_bazel_integration_testing/83c0657f503f382f12bcd2ce3736a72196ef5e5e.tar.gz: Unknown host: github.com
ERROR: error loading package '': Encountered error while reading extension file 'tools/repositories.bzl': no such package '@com_github_bazelbuild_bazel_integration_testing//tools': java.io.IOException: Error downloading [https://github.com/bazelbuild/bazel-integration-testing/archive/83c0657f503f382f12bcd2ce3736a72196ef5e5e.tar.gz] to /build/output/external/com_github_bazelbuild_bazel_integration_testing/83c0657f503f382f12bcd2ce3736a72196ef5e5e.tar.gz: Unknown host: github.com
INFO: Elapsed time: 2.438s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (0 packages loaded)
FAILED: Build did NOT complete successfully (0 packages loaded)
builder for '/nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv' failed with exit code 1
error: build of '/nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv' on 'ssh://builder@13.56.251.157' failed: builder for '/nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv' failed with exit code 1
builder for '/nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv' failed with exit code 1
error: build of '/nix/store/fbxyc667imbrkhl7dp0npvynlca46w97-bazel-watcher-0.10.3.drv' failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.6, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `""`
 - channels(kalbasit): `"home-manager-18.09, nixpkgs-18.09.932.09195057114"`
 - channels(yl): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

cc @Profpatsch @guibou

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63838
