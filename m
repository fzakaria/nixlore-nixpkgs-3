From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium and Google Chrome need new maintainers
Date: Sat, 25 Jan 2020 00:28:14 +0000
Message-ID: <78450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78450
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Chromium and Google Chrome packages are desperately in need of a new maintainer (since updates are very security critical in both cases).

Ideally we'd have a team of multiple maintainers or at least multiple testers to test on multiple architectures and multiple channels.

The testing should cover the following cases:

### nixos-unstable

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromium | - | @danielfullmer |
| x86_64 | nixosTests.chromium | -  | @danielfullmer  |
| x86_64 | google-chrome | - | - |
| aarch64 | chromium | - | @thefloweringash |

Related: `ungoogled-chromium` maintainer: @squalus (`x86_64`)

### Stable channels (testers for backports):

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromium | - | @Frostman  |
| x86_64 | nixosTests.chromium | -  | @Frostman |
| x86_64 | google-chrome | - | - |
| aarch64 | chromium | - | - |

And optionally (Hydra only builds the stable channel!) also the beta channels: `chromiumBeta` and `google-chrome-beta`.
The `dev` channel should not delay updates IMO and should probably be used for testing only (can be useful to test and fix build failures in advance).

Tests (should cover the essential functionality, minor regressions can also be fixed later):
Browser startup + version matches, Random Browsing, Video+Audio (YouTube), [WebGL](https://get.webgl.org/), and JS + WASM.
(Optional: Widevine CDM (proprietary), VA-API (requires a rebuild), ~~[Octane 2.0 JavaScript Benchmark](https://chromium.github.io/octane/)~~, X11/XWayland + different GPUs (GPU acceleration)).

Unfortunately the build requirements for Chromium are quite demanding ([source](https://chromium.googlesource.com/chromium/src/+/master/docs/linux/build_instructions.md#system-requirements)):
- A 64-bit machine + enough RAM (officially >8GB, but the Nix build seems to only need ~2GB)
- A high-end CPU or a lot of patience (builds can easily take 2-6 hours, depending on your setup)
- 10-20GB of free disk space (tarball: ~750MB, unpacked: ~6.2GB, during build: a few more GB)

Which means this requires some dedication and/or hardware.

### Workflow

Notifications of new updates can be acquired via the following RSS feed:
https://chromereleases.googleblog.com/feeds/posts/default (filter for `Stable Channel Update for Desktop`).

Typically, within a few hours of an upstream release being available, a source tarball is also available and `pkgs/applications/networking/browsers/chromium/update.sh` can be used to update `upstream-info.nix`. Note that when upstream does not have a tarball yet, `update.sh` may silently fail to update a hash in `upstream-info.nix`, making it look like the version was updated while retaining the old hash.

All updates are considered security-critical need to be backported to the stable channel (i.e. open a separate PR).

### Hints

In upcoming releases, I expect WebGL to break again because of a libGLESv2.so loading issue that [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/patches/dont-use-ANGLE-by-default.patch) is working around, watch out for that.

Unverified: Use the `--cores` option to build with ~2x the numbers of threads/cores to avoid only 50% CPU utilization/load.

---

**TODO:** Add more relevant information (feel free to ask questions).
~~**TODO:** Need to package [79.0.3945.130](http://feedproxy.google.com/~r/GoogleChromeReleases/~3/4rPCdVqP_uc/stable-channel-update-for-desktop_16.html) (released 2020-01-16).~~

**Credits:** @ivan (Workflow & Hints), @thefloweringash (Table for the "Testing-Matrix")

cc: @bendlas @thefloweringash @msteen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78450
