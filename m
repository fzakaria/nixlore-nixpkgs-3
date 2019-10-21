From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tensorflow build is broken on master
Date: Mon, 21 Oct 2019 19:51:31 +0000
Message-ID: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
build fails

```
Analyzing: 2 targets (358 packages loaded, 7386 targets configured)
    currently loading: tensorflow/core/platform/cloud
ERROR: /build/output/external/jpeg/BUILD.bazel:220:15: in nocopts attribute of cc_library rule @jpeg//:simd_x86_64: This attribute was removed. See https://github.com/bazelbuild/bazel/issues/8706 for details.
Analyzing: 2 targets (359 packages loaded, 7419 targets configured)
    currently loading: tensorflow/core/platform/cloud
ERROR: /build/output/external/jpeg/BUILD.bazel:220:15: in nocopts attribute of cc_library rule @jpeg//:simd_x86_64: This attribute was removed. See https://github.com/bazelbuild/bazel/issues/8706 for details.
Analyzing: 2 targets (359 packages loaded, 7419 targets configured)
    currently loading: tensorflow/core/platform/cloud
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted: Analysis of target '@jpeg//:simd_x86_64' failed; build aborted
Analyzing: 2 targets (360 packages loaded, 7419 targets configured)
INFO: Elapsed time: 7.017s
Analyzing: 2 targets (360 packages loaded, 7419 targets configured)
INFO: 0 processes.
Analyzing: 2 targets (360 packages loaded, 7419 targets configured)
FAILED: Build did NOT complete successfully (360 packages loaded, 7419 targets\
 configured)
FAILED: Build did NOT complete successfully (360 packages loaded, 7419 targets\
 configured)
```

**To Reproduce**
`nix-build -A python3Packages.tensorlfow`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71578
