From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nvidia-x11: document driver updates and custom versions
Date: Sun, 04 Oct 2026 15:02:15 +0000
Message-ID: <570177.patch.fda908736bbc@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/fda908736bbc200384a3719d12032bc44879f759
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pkgs/os-specific/linux/nvidia-x11/README.md, covering how a driver is added
or updated, how hashes are obtained and verified, and how to call mkDriver with
a custom version. The hardware.nvidia.package option points at it.

Assisted-by: omp:DeepSeek V4.1 Flash
---
 nixos/modules/hardware/video/nvidia.nix     |   3 +-
 pkgs/os-specific/linux/nvidia-x11/README.md | 154 ++++++++++++++++++++
 2 files changed, 156 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/README.md

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index d57722d0ccfa..651296ff07eb 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -432,7 +432,8 @@ in
           your configured kernel.
 
           For custom versions, you can use `nvidiaPackages.mkDriver`; see
-          `pkgs/os-specific/linux/nvidia-x11/default.nix` for examples.
+          `pkgs/os-specific/linux/nvidia-x11/README.md` for an example and how
+          to obtain the hashes.
         '';
       };
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/README.md b/pkgs/os-specific/linux/nvidia-x11/README.md
new file mode 100644
index 000000000000..d3b097bf1120
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/README.md
@@ -0,0 +1,154 @@
+# NVIDIA driver packages
+
+The drivers are built from the files here.
+`default.nix` defines the branches, and `generic.nix` builds each one.
+`pkgs.linuxPackages.nvidiaPackages.<branch>` is the driver package for that kernel, with its kernel modules and userspace tools in its `passthru`.
+`mkDriver` builds a driver version that is not in nixpkgs.
+
+```nix
+{
+  # from linuxPackages: the driver, its kernel modules and its tools
+  driver = pkgs.linuxPackages.nvidiaPackages.production;
+  module = pkgs.linuxPackages.nvidiaPackages.production.mod;
+}
+```
+
+`pkgs.linuxPackages.nvidiaPackages` is a `lib.makeExtensible` set, so a branch can be added or replaced with `extend`.
+
+The driver package has these outputs:
+
+| output     | what it is |
+| ---------- | ---------- |
+| `out`      | the userspace libraries |
+| `bin`      | the binaries, such as `nvidia-smi` |
+| `lib32`    | the 32-bit libraries, where the branch provides them |
+| `modsrc`   | the kernel module sources |
+| `firmware` | the GSP firmware, when the branch has open sources or fabricmanager |
+
+The package's `passthru` has the kernel modules and the tools:
+
+| attribute | what it is |
+| --------- | ---------- |
+| `mod` | the proprietary kernel module |
+| `open` | the open kernel module, or `null` when the branch has no open sources |
+| `settings` | nvidia-settings, with `libXNVCtrl` in its `passthru`; `{ }` on the `dc_*` branches |
+| `persistenced` | nvidia-persistenced |
+| `fabricmanager` | nv-fabricmanager, on the data center branches only |
+| `modprobe` | nvidia-modprobe |
+| `settingsVersion`, `persistencedVersion`, `fabricmanagerVersion`, `modprobeVersion` | the version each tool was built from |
+
+## Add or update a driver in nixpkgs
+
+Add an entry to `default.nix`, or change the hashes of an existing one:
+
+```nix
+{
+  production = generic {
+    version = "595.104.02";
+    sha256_64bit = "sha256-...";
+    sha256_aarch64 = "sha256-...";
+    openSha256 = "sha256-...";
+    settingsSha256 = "sha256-...";
+    persistencedSha256 = "sha256-...";
+    modprobeSha256 = "sha256-...";
+  };
+}
+```
+
+`version`, `sha256_64bit` and `modprobeSha256` are required.
+Every branch has nvidia-modprobe because the NixOS module needs `cfg.package.modprobe` for its udev rules.
+The rest are optional and select the sources a branch ships:
+
+- `sha256_32bit` adds the i686 driver archive.
+  Drivers older than 391 need it.
+- `sha256_aarch64` adds the aarch64 driver archive.
+- `openSha256` enables the open kernel modules.
+  The hash covers both the GitHub archive and the NVIDIA-hosted tarball, after `postFetch` removes `.github` and `CHANGELOG.md`.
+- `settingsSha256` and `persistencedSha256` are needed unless `useSettings = false` or `usePersistenced = false`.
+  Both tools are on by default.
+  `fabricmanagerSha256` only matters with `useFabricmanager = true`, which the data center entries set.
+  `settingsVersion`, `persistencedVersion`, `fabricmanagerVersion` and `modprobeVersion` default to `version` and need setting only when a component follows another version, as `vulkan_beta` does.
+- `url` overrides the binary driver URL instead of deriving it from `version`.
+  `vulkan_beta` and the data center drivers use it.
+
+The `open`, `modprobe`, `settings` and `persistenced` sources go through `fetchFromGithubOrNvidia`: the GitHub archive is tried first, the NVIDIA-hosted tarball is the fallback, and one hash covers both.
+The open kernel module source removes `.github` and `CHANGELOG.md` in `postFetch` before hashing, because the two archives do not ship the same files.
+The binary driver and fabricmanager archive use a plain `fetchurl`.
+
+A version change changes the hashes.
+Update them with the helper script in `maintainers/scripts/nvidia-source-hashes`, or by building and reading the mismatch error (see the next section).
+
+Adding a legacy driver also means adding a `nvidia_x11_legacy*` alias in `pkgs/top-level/linux-kernels.nix`.
+
+## Get and check hashes
+
+`maintainers/scripts/nvidia-source-hashes/verify.sh` covers every URL of every source in `linuxPackages.nvidiaPackages`.
+Run it from the nixpkgs checkout.
+
+The salt defeats caches and substituters, so the check runs against the network.
+It does not defeat a previous run of this script on the same machine, so run it after each change rather than twice.
+
+```sh
+# print the hash that each URL serves, for the sources of one driver
+./maintainers/scripts/nvidia-source-hashes/verify.sh --prefetch --path beta
+
+# check the hashes already declared in nixpkgs
+./maintainers/scripts/nvidia-source-hashes/verify.sh --path beta
+
+# list the checks without downloading anything
+./maintainers/scripts/nvidia-source-hashes/verify.sh --list
+```
+
+`--prefetch` downloads the selected URLs and prints the hash each yields, computed the way nixpkgs computes it: the unpacked tree for the `fetchzip` sources, after `postFetch` for the open kernel modules.
+Paste the value into the matching hash field.
+One hash covers all URLs of a source, so the values printed for those URLs must match.
+
+Without `--prefetch` the script checks the declared hashes and reports mismatches.
+`--path` filters by component path, such as `production` or `open`.
+`--systems` restricts the platforms, and `--list` shows what would run without downloading.
+
+Each URL is tested on its own.
+A normal build stops at the first URL that works, so it never notices a hash that only matches one of them.
+
+A URL that does not exist yet is reported separately and does not fail the run, because GitHub and NVIDIA publish the same release at different times.
+Pass `--strict` to treat it as a failure.
+
+## Use a custom driver version in your configuration
+
+For a version that is not in nixpkgs, call `mkDriver` from the kernel's package set so the kernel modules match your kernel:
+
+```nix
+{ config, ... }:
+{
+  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
+    version = "595.104.02";
+    sha256_64bit = "";
+    sha256_aarch64 = "";
+    openSha256 = "";
+    settingsSha256 = "";
+    persistencedSha256 = "";
+    modprobeSha256 = "";
+  };
+}
+```
+
+Leave a hash you do not have as `""`, or set it to `lib.fakeHash` when `lib` is in scope.
+Either way Nix fetches the source, fails the fixed-output check, and prints the hash it got:
+
+```
+error: hash mismatch in fixed-output derivation '...':
+         specified: sha256-AAAA...=
+            got:    sha256-...
+```
+
+Copy the `got` value into the matching argument and build again.
+Repeat for each component your configuration builds.
+The binary driver needs `sha256_64bit`.
+`settingsSha256` and `persistencedSha256` are needed unless you set `useSettings = false` or `usePersistenced = false`.
+
+`sha256_aarch64` is only used for aarch64 builds.
+`sha256_32bit` also matters on x86_64 for drivers older than 391: their `lib32` is the i686 build of the `Linux-x86` archive, and `hardware.graphics.enable32Bit` puts that output into `extraPackages32`.
+
+The open sources list two URLs and the single `openSha256` has to match both, so use the hash from whichever URL your network can reach.
+
+`hardware.nvidia.open` selects the open kernel modules from the driver package.
