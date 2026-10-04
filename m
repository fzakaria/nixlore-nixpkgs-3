From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nvidia-x11: build each driver in a factory and expose it as a scope
Date: Sun, 04 Oct 2026 15:02:19 +0000
Message-ID: <570177.patch.25d638486409@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/25d638486409788a3f10cd05fb0ba445f5eba0fe
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default.nix is a factory: called once by pkgs it builds the driver and the
userspace tools, called again by linuxPackages with a kernel it adds the kernel
modules to the same branch. pkgs.nvidiaPackages.production.driver and
pkgs.linuxPackages.nvidiaPackages.production.driver are the same derivation.

nvidiaPackages.<branch> is an attribute set, with the driver as .driver and the
tools as siblings. A branch is a lib.makeExtensible set, not a lib.makeScope:
makeScope binds a callPackage that forces every member, and the removed output
names below have to stay lazy.

The four removed output names (.out, .bin, .lib32, .firmware) warn and return
.driver.<name> where the branch has one; .modsrc always throws.

kernel-modules.nix and the four tool files take supportedPlatforms instead of
platforms, since callPackage fills a parameter of that name from pkgs.platforms,
which is an attrset, while meta.platforms has to be a list.

hardware.nvidia.package is the branch, and hardware.nvidia.kernelModules is the
module built for the configured kernel, following package and
hardware.nvidia.open. Its defaultText states the rule instead of the resolved
value, since the lookup goes through an internal binding.

The nvidia_x11 aliases keep the branch's tools and modules, so a consumer that
read .settings or .mod from the alias still builds, and the warning names the
new path. In-tree consumers are updated separately.

Assisted-by: omp:Space Bunny Alpha
---
 doc/release-notes/rl-2705.section.md          |  24 +-
 .../scripts/nvidia-source-hashes/default.nix  |  12 +-
 .../manual/release-notes/rl-2705.section.md   |  17 +
 nixos/modules/hardware/video/nvidia.nix       | 156 +++--
 pkgs/os-specific/linux/nvidia-x11/README.md   |  72 ++-
 .../os-specific/linux/nvidia-x11/binaries.nix |  29 +-
 pkgs/os-specific/linux/nvidia-x11/default.nix | 566 +++++++++---------
 .../linux/nvidia-x11/fabricmanager.nix        |   4 +-
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 475 +++++++++------
 .../linux/nvidia-x11/installer.nix            |   6 +-
 .../linux/nvidia-x11/kernel-modules.nix       |  24 +-
 .../os-specific/linux/nvidia-x11/modprobe.nix |   4 +-
 .../linux/nvidia-x11/persistenced.nix         |   4 +-
 .../os-specific/linux/nvidia-x11/settings.nix |   4 +-
 pkgs/top-level/aliases.nix                    |   2 +-
 pkgs/top-level/all-packages.nix               |   4 +
 pkgs/top-level/linux-kernels.nix              |  96 ++-
 17 files changed, 892 insertions(+), 607 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 5416656adb24..349bdbea3033 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -44,10 +44,26 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
-- `nvidia-modprobe` now comes from the driver branch:
-  `linuxPackages.nvidiaPackages.<branch>.modprobe`. The old name
-  `pkgs.nvidia-modprobe` is a warning alias for
-  `linuxPackages.nvidiaPackages.latest.modprobe`.
+- `nvidia-modprobe` now comes from the driver branch. Use
+  `nvidiaPackages.<branch>.modprobe`, or
+  `linuxPackages.nvidiaPackages.<branch>.modprobe` where a kernel is involved.
+  The old name `pkgs.nvidia-modprobe` is a warning alias for
+  `nvidiaPackages.latest.modprobe`.
+
+- `linuxPackages.nvidiaPackages.<branch>` is now an attribute set containing
+  `.driver`, `.settings`, `.modprobe`, `.persistenced`, `.fabricmanager`,
+  `.mod` and `.open`. `.settings` and `.persistenced` can be `null`. The new
+  top-level `pkgs.nvidiaPackages` has the same drivers without a kernel.
+
+  ```diff
+  -buildInputs = [ linuxPackages.nvidia_x11.settings.libXNVCtrl ];
+  +buildInputs = [ pkgs.nvidiaPackages.stable.settings.libXNVCtrl ];
+  ```
+
+  The old output names `.out`, `.bin`, `.lib32` and `.firmware` warn and return
+  the driver's output or passthru entry where the branch has one.
+  `.modsrc` throws; the kernel module is built from the installer's unpacked
+  tree.
 
 - `nvidia-settings` now finds its application-profile key documentation in the
   XDG data directories instead of a path patched into the source. The NixOS
diff --git a/maintainers/scripts/nvidia-source-hashes/default.nix b/maintainers/scripts/nvidia-source-hashes/default.nix
index 37da8e997a2b..b2e1602ce502 100644
--- a/maintainers/scripts/nvidia-source-hashes/default.nix
+++ b/maintainers/scripts/nvidia-source-hashes/default.nix
@@ -6,14 +6,10 @@
 # derivation that downloads one URL of a source and checks it against the hash
 # nixpkgs declares.
 #
-# Nothing here knows about the NVIDIA scope, about its component names or
-# about concrete URLs.  The scope is walked recursively: plain attribute
-# sets are descended into (so a driver version is found just like any other
-# set) and every derivation whose `.src` is a fixed-output derivation with
-# `urls`/`url` becomes one test per URL.  A derivation also contributes the
-# entries of its `passthru`, one level deep, which is how the extra packages are
-# exposed today; when they move into a scope instead, the plain attribute set
-# recursion picks them up.
+# The scope is walked recursively. Plain attribute sets are descended into,
+# so a driver branch is found like any other set, and every derivation whose
+# `.src` is a fixed-output derivation with `urls`/`url` becomes one test per
+# URL; a derivation also contributes its `passthru`, one level deep.
 #
 # Each derivation is salted with `pkgs.testers.invalidateFetcherByDrvHash`, so no
 # cache or substituter can satisfy it. A previous run of this script on the same
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 38c7b5e4ed94..72c842c0a975 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -121,6 +121,23 @@
     };
   ```
 
+- `hardware.nvidia.package` now takes a branch from `nvidiaPackages`; setting a
+  driver package fails the type check. Configurations that read the driver's
+  outputs need `.driver`:
+
+  ```diff
+  -environment.systemPackages = [ config.hardware.nvidia.package ];
+  +environment.systemPackages = [ config.hardware.nvidia.package.driver ];
+  ```
+
+  The kernel module moved to the new `hardware.nvidia.kernelModules` option,
+  which follows `package` and `hardware.nvidia.open` by default.
+
+- The driver packages are in `pkgs.nvidiaPackages.<branch>.driver` and no
+  longer need a kernel package set. The `nvidia_x11*` and `nvidia_dc` names
+  under `linuxPackages` keep their tools and modules and warn. For the kernel
+  modules use `.mod` or `.open` on the branch.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 9438c5f3163d..f0a41780d472 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -6,12 +6,39 @@
 }:
 let
   nvidiaEnabled = lib.elem "nvidia" config.services.xserver.videoDrivers;
-  nvidia_x11 = if cfg.enabled then cfg.package else null;
+  nvidia_x11 = if cfg.enabled then cfg.package.driver else null;
+
+  # `hardware.nvidia.package` is a branch (driver plus tools) of the
+  # `pkgs.nvidiaPackages` scope, not a driver package itself.
+  nvidiaBranchType = lib.types.mkOptionType {
+    name = "nvidia driver branch";
+    description = "a branch of the nvidiaPackages scope";
+    descriptionClass = "noun";
+    check = x: lib.isAttrs x && x ? branch && x ? driver && x ? version;
+    # Two definitions must be a conflict, not a silent field-by-field merge of
+    # two different branches.
+    merge = lib.mergeOneOption;
+  };
 
   cfg = config.hardware.nvidia;
 
   inherit (config.boot.kernelPackages) nvidiaPackages;
 
+  # A branch from `config.boot.kernelPackages.nvidiaPackages` carries its kernel
+  # modules; a top-level branch does not, so look it up by branch name there.
+  kernelBranch =
+    if cfg.package ? mod then
+      cfg.package
+    else if nvidiaPackages ? ${cfg.package.branch} then
+      nvidiaPackages.${cfg.package.branch}
+    else
+      throw ''
+        hardware.nvidia.package is built from ${cfg.package.branch} sources, which is not
+        a branch of config.boot.kernelPackages.nvidiaPackages. Use
+        config.boot.kernelPackages.nvidiaPackages.mkDriver for a version that is not in
+        nixpkgs, so that the kernel modules come from the same sources.
+      '';
+
   useOpenModules = cfg.open == true;
 
   pCfg = cfg.prime;
@@ -20,6 +47,8 @@ let
   reverseSyncCfg = pCfg.reverseSync;
   primeEnabled = syncCfg.enable || reverseSyncCfg.enable || offloadCfg.enable;
   busIDType = lib.types.strMatching "([[:print:]]+:[0-9]{1,3}(@[0-9]{1,10})?:[0-9]{1,2}:[0-9])?";
+  # The driver carries the effective value: a branch that bundles an IBT-aware
+  # driver reports it there, and `binaries.nix` folds in the version rule.
   ibtSupport = useOpenModules || (nvidia_x11.ibtSupport or false);
   settingsFormat = pkgs.formats.keyValue { };
   nvlsmSettingsFormat = pkgs.formats.keyValue {
@@ -181,7 +210,7 @@ in
           Requires NVIDIA driver version 595 or newer, and the open source kernel modules.
         ''
         // {
-          default = useOpenModules && lib.versionAtLeast nvidia_x11.version "595";
+          default = useOpenModules && lib.versionAtLeast cfg.package.version "595";
           defaultText = lib.literalExpression ''
             config.hardware.nvidia.open == true && lib.versionAtLeast config.hardware.nvidia.package.version "595"
           '';
@@ -377,11 +406,9 @@ in
       '';
 
       branch = lib.mkOption {
-        type =
-          (lib.types.enum (builtins.attrNames (lib.filterAttrs (_: lib.isDerivation) nvidiaPackages)))
-          // {
-            description = "one of the available driver branches in `pkgs/os-specific/linux/nvidia-x11/default.nix`";
-          };
+        type = (lib.types.enum pkgs.nvidiaPackages.branches) // {
+          description = "one of the available driver branches in `pkgs/os-specific/linux/nvidia-x11/default.nix`";
+        };
         default = if cfg.datacenter.enable then "dc" else "stable";
         defaultText = lib.literalExpression ''
           if config.hardware.nvidia.datacenter.enable then "dc" else "stable"
@@ -411,6 +438,10 @@ in
             no longer support (often Maxwell through Volta; roughly GeForce GTX 9xx
             through 10xx, plus rare Volta cards like TITAN V).
 
+          - legacy_535, legacy_470, legacy_390, legacy_340:
+            Older long-lived series. 470 is the last branch with Kepler support,
+            390 the last with 32-bit x86, and 340 the last with Fermi.
+
           - vulkan_beta:
             The Vulkan developer beta driver, for users interested in testing new
             Vulkan features.
@@ -418,30 +449,60 @@ in
       };
 
       package = lib.mkOption {
-        type = lib.types.package;
-        default = nvidiaPackages.${cfg.branch};
-        defaultText = lib.literalExpression "config.boot.kernelPackages.nvidiaPackages.\${config.hardware.nvidia.branch}";
-        example = lib.literalExpression "config.boot.kernelPackages.nvidiaPackages.legacy_470";
+        type = nvidiaBranchType;
+        default = pkgs.nvidiaPackages.${cfg.branch};
+        defaultText = lib.literalExpression "pkgs.nvidiaPackages.\${config.hardware.nvidia.branch}";
+        example = lib.literalExpression "pkgs.nvidiaPackages.legacy_470";
         description = ''
-          The NVIDIA driver package to use.
+          The NVIDIA driver to use, as a branch of `nvidiaPackages`.
+          It holds the driver libraries (`.driver`), the userspace tools
+          (`.settings`, `.modprobe`, `.persistenced`) and, when taken from
+          `config.boot.kernelPackages.nvidiaPackages`, the kernel modules
+          (`.mod`, `.open`).
 
           Prefer using {option}`hardware.nvidia.branch` when possible.
 
-          If you set this option, it is recommended to pick a package from
-          `config.boot.kernelPackages.nvidiaPackages` so the driver build matches
-          your configured kernel.
-
-          For custom versions, you can use `nvidiaPackages.mkDriver`; see
+          For custom versions, use the kernel's own factory,
+          `config.boot.kernelPackages.nvidiaPackages.mkDriver`, so that the
+          kernel modules come from the same sources; see
           `pkgs/os-specific/linux/nvidia-x11/README.md` for an example and how
           to obtain the hashes.
         '';
       };
 
+      kernelModules = lib.mkOption {
+        type = lib.types.package;
+        default =
+          let
+            module = kernelBranch.${if useOpenModules then "open" else "mod"};
+          in
+          if module == null then
+            throw ''
+              The selected NVIDIA package does not provide open kernel modules.
+              Set hardware.nvidia.open to false, or choose a branch that ships open
+              module sources.
+            ''
+          else
+            module;
+        defaultText = lib.literalExpression ''
+          config.boot.kernelPackages.nvidiaPackages.''${config.hardware.nvidia.package.branch}.''${if config.hardware.nvidia.open == true then "open" else "mod"}
+        '';
+        example = lib.literalExpression ''
+          config.boot.kernelPackages.nvidiaPackages.legacy_470.mod
+        '';
+        description = ''
+          The NVIDIA kernel module to install, built for the configured
+          kernel. Defaults to the module belonging to
+          {option}`hardware.nvidia.package`, taking `open` instead of `mod`
+          when {option}`hardware.nvidia.open` is set.
+        '';
+      };
+
       open = lib.mkOption {
         example = true;
         description = "Whether to enable the open source NVIDIA kernel module.";
         type = lib.types.nullOr lib.types.bool;
-        default = if lib.versionOlder nvidia_x11.version "560" then false else null;
+        default = if lib.versionOlder cfg.package.version "560" then false else null;
         defaultText = lib.literalExpression ''
           if lib.versionOlder config.hardware.nvidia.package.version "560" then false else null
         '';
@@ -452,7 +513,7 @@ in
           the GPU System Processor (GSP) on the video card
         ''
         // {
-          default = useOpenModules || lib.versionAtLeast nvidia_x11.version "555";
+          default = useOpenModules || lib.versionAtLeast cfg.package.version "555";
           defaultText = lib.literalExpression ''
             config.hardware.nvidia.open == true || lib.versionAtLeast config.hardware.nvidia.package.version "555"
           '';
@@ -498,10 +559,19 @@ in
               '';
             }
             {
-              assertion = !cfg.open || (nvidia_x11.open != null);
+              assertion = !cfg.kernelModules ? branch || cfg.package.branch == cfg.kernelModules.branch;
+              message = ''
+                hardware.nvidia.package is built from the ${cfg.package.branch} sources, but
+                hardware.nvidia.kernelModules is built from the ${cfg.kernelModules.branch} ones.
+                The two must come from the same driver.
+              '';
+            }
+            {
+              # A branch always has `open`; it is null when the branch has no
+              # open module sources.
+              assertion = !useOpenModules || kernelBranch.open != null;
               message = ''
                 The selected NVIDIA package does not provide open kernel modules.
-                Set hardware.nvidia.open = false or choose a package branch with open module support.
               '';
             }
             {
@@ -656,12 +726,12 @@ in
             }
 
             {
-              assertion = cfg.gsp.enable -> (cfg.package ? firmware);
+              assertion = cfg.gsp.enable -> (nvidia_x11 ? firmware);
               message = "This version of NVIDIA driver does not provide a GSP firmware.";
             }
 
             {
-              assertion = useOpenModules -> (cfg.package ? open);
+              assertion = useOpenModules -> (kernelBranch.open != null);
               message = "This version of NVIDIA driver does not provide a corresponding opensource kernel driver.";
             }
 
@@ -791,8 +861,10 @@ in
           hardware.graphics.extraPackages = lib.optional cfg.videoAcceleration pkgs.nvidia-vaapi-driver;
 
           environment.systemPackages =
-            lib.optional cfg.nvidiaSettings nvidia_x11.settings
-            ++ lib.optional cfg.nvidiaPersistenced nvidia_x11.persistenced
+            lib.optional (cfg.nvidiaSettings && cfg.package.settings != null) cfg.package.settings
+            ++ lib.optional (
+              cfg.nvidiaPersistenced && cfg.package.persistenced != null
+            ) cfg.package.persistenced
             ++ lib.optional offloadCfg.enableOffloadCmd (
               pkgs.writeShellScriptBin cfg.prime.offload.offloadCmdMainProgram ''
                 export __NV_PRIME_RENDER_OFFLOAD=1
@@ -844,7 +916,7 @@ in
                     Type = "forking";
                     Restart = "always";
                     PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                    ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
+                    ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
                     ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
                   };
                 };
@@ -880,8 +952,8 @@ in
             "d /run/nvidia-xdriver 0770 root users"
           ]
           ++
-            lib.optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
-              "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${nvidia_x11.persistenced}/origBin/nvidia-persistenced";
+            lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
+              "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
 
           hardware.nvidia.moduleParams = lib.mkMerge (
             lib.optional (offloadCfg.enable || cfg.modesetting.enable) { nvidia-drm.modeset = 1; }
@@ -901,7 +973,7 @@ in
           );
 
           boot = {
-            extraModulePackages = if useOpenModules then [ nvidia_x11.open ] else [ nvidia_x11.mod ];
+            extraModulePackages = [ cfg.kernelModules ];
             # nvidia-uvm is required by CUDA applications.
             kernelModules = lib.optionals config.services.xserver.enable [
               "nvidia"
@@ -946,12 +1018,12 @@ in
         (lib.mkIf (cfg.datacenter.enable) (
           let
             nvswitchEnabled = cfg.datacenter.nvswitch.enable;
-            # Since these rely on the `nvidia_x11.fabricmanager` derivation, they're
+            # Since these rely on the `cfg.package.fabricmanager` derivation, they're
             # unsuitable to be mentioned in the configuration defaults, but they _can_
             # be overridden in `cfg.datacenter.settings` if needed.
             fabricManagerConfDefaults = {
-              TOPOLOGY_FILE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
-              DATABASE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
+              TOPOLOGY_FILE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
+              DATABASE_PATH = "${cfg.package.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
             };
             nv-fab-conf = settingsFormat.generate "fabricmanager.conf" (
               fabricManagerConfDefaults
@@ -979,12 +1051,12 @@ in
                 '';
               };
 
-              boot.extraModulePackages = if useOpenModules then [ nvidia_x11.open ] else [ nvidia_x11.mod ];
+              boot.extraModulePackages = [ cfg.kernelModules ];
 
               systemd = {
                 tmpfiles.rules =
-                  lib.optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
-                    "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${nvidia_x11.persistenced}/origBin/nvidia-persistenced";
+                  lib.optional (cfg.package.persistenced != null && config.virtualisation.docker.enableNvidia)
+                    "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${cfg.package.persistenced}/origBin/nvidia-persistenced";
 
                 services = lib.mkMerge [
                   {
@@ -997,7 +1069,7 @@ in
                       serviceConfig = {
                         Type = "forking";
                         TimeoutStartSec = 240;
-                        ExecStart = "${lib.getExe nvidia_x11.fabricmanager} -c ${nv-fab-conf}";
+                        ExecStart = "${lib.getExe cfg.package.fabricmanager} -c ${nv-fab-conf}";
                         LimitCORE = "infinity";
                       };
                     };
@@ -1010,7 +1082,7 @@ in
                         Type = "forking";
                         Restart = "always";
                         PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                        ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
+                        ExecStart = "${lib.getExe cfg.package.persistenced} --verbose";
                         ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
                       };
                     };
@@ -1019,8 +1091,10 @@ in
               };
 
               environment.systemPackages =
-                lib.optional cfg.datacenter.enable nvidia_x11.fabricmanager
-                ++ lib.optional cfg.nvidiaPersistenced nvidia_x11.persistenced;
+                lib.optional (cfg.datacenter.enable && cfg.package.fabricmanager != null) cfg.package.fabricmanager
+                ++ lib.optional (
+                  cfg.nvidiaPersistenced && cfg.package.persistenced != null
+                ) cfg.package.persistenced;
             }
 
             # NVSwitch / NVLSM
@@ -1059,10 +1133,10 @@ in
                 fabricManagerStartScript =
                   pkgs.runCommand "nvidia-fabricmanager-start" { nativeBuildInputs = [ pkgs.makeWrapper ]; }
                     ''
-                      cp ${nvidia_x11.fabricmanager}/bin/nvidia-fabricmanager-start.sh nvidia-fabricmanager-start.sh
+                      cp ${cfg.package.fabricmanager}/bin/nvidia-fabricmanager-start.sh nvidia-fabricmanager-start.sh
                       chmod +w nvidia-fabricmanager-start.sh
                       substituteInPlace nvidia-fabricmanager-start.sh \
-                        --replace-fail "/usr/bin/nv-fabricmanager" "${nvidia_x11.fabricmanager}/bin/nv-fabricmanager" \
+                        --replace-fail "/usr/bin/nv-fabricmanager" "${cfg.package.fabricmanager}/bin/nv-fabricmanager" \
                         --replace-fail "/opt/nvidia/nvlsm/sbin/nvlsm" "${nvlsmPkg}/sbin/nvlsm"
                       mkdir -p $out/bin
                       mv nvidia-fabricmanager-start.sh $out/bin/nvidia-fabricmanager-start
diff --git a/pkgs/os-specific/linux/nvidia-x11/README.md b/pkgs/os-specific/linux/nvidia-x11/README.md
index de78f53fd525..3aa9f676da29 100644
--- a/pkgs/os-specific/linux/nvidia-x11/README.md
+++ b/pkgs/os-specific/linux/nvidia-x11/README.md
@@ -1,37 +1,48 @@
 # NVIDIA driver packages
 
 The drivers are built from the files here.
-`default.nix` defines the branches, and `generic.nix` builds each one.
-`pkgs.linuxPackages.nvidiaPackages.<branch>` is the driver package for that kernel, with its kernel modules and userspace tools in its `passthru`.
-`mkDriver` builds a driver version that is not in nixpkgs.
+`default.nix` is a factory: without a kernel it returns the driver and the userspace tools of every branch, and `linuxPackages` calls it again with one to get the kernel modules too.
 
 ```nix
 {
-  # from linuxPackages: the driver, its kernel modules and its tools
-  driver = pkgs.linuxPackages.nvidiaPackages.production;
-  module = pkgs.linuxPackages.nvidiaPackages.production.mod;
+  # from default.nix, no kernel: the driver and tools
+  driver = pkgs.nvidiaPackages.production.driver;
+
+  # the same factory, with a kernel: the same driver, plus the modules
+  kernelModule = pkgs.linuxPackages.nvidiaPackages.production.mod;
 }
 ```
 
-`pkgs.linuxPackages.nvidiaPackages` is a `lib.makeExtensible` set, so a branch can be added or replaced with `extend`.
+`nvidiaPackages` is a `lib.makeScope` set, so a new branch can be added with `overrideScope`.
+A branch is a `lib.makeExtensible` set with these members:
 
-The driver package has these outputs:
+- `branch`: the branch name, e.g. `production`
+- `version`: the driver version
+- `driver`: the driver package: `out` and `bin` always, `firmware` when the branch has open sources or fabricmanager, and `lib32` only when the driver archive bundles the 32-bit libraries
+- `installer`: the unpacked installer archive the driver and kernel modules are built from
+- `installer32`: the i686 installer archive, present only when the 32-bit libraries come from a separate archive
+- `settings`: nvidia-settings, with `libXNVCtrl` in its `passthru`; `null` on the `dc_*` branches
+- `modprobe`: nvidia-modprobe
+- `persistenced`: nvidia-persistenced
+- `fabricmanager`: nv-fabricmanager, on the data center branches only
+- `mod`, `open`: the kernel modules, only from `linuxPackages`
 
-- `out`: the userspace libraries
-- `bin`: the binaries, such as `nvidia-smi`
-- `lib32`: the 32-bit libraries, where the branch provides them
-- `modsrc`: the kernel module sources
-- `firmware`: the GSP firmware, when the branch has open sources or fabricmanager
+The branch also has `ibtSupport`, `useGLVND` and `useProfiles`.
+`settingsVersion`, `persistencedVersion`, `fabricmanagerVersion` and `modprobeVersion` record the version each component was built from.
 
-The package's `passthru` has the kernel modules and the tools:
+`out`, `bin`, `firmware` and `lib32` warn and return the driver's own output or `passthru` entry of that name when the branch has one.
+`modsrc` always throws.
+`legacy_340`, `legacy_390` and `legacy_470` have no `firmware`.
+`lib32` is only present on hosts that build i686 (such as x86_64, where `legacy_340` and `legacy_390` have it, and not on aarch64).
 
-- `mod`: the proprietary kernel module
-- `open`: the open kernel module, or `null` when the branch has no open sources
-- `settings`: nvidia-settings, with `libXNVCtrl` in its `passthru`; `{ }` on the `dc_*` branches
-- `persistenced`: nvidia-persistenced
-- `fabricmanager`: nv-fabricmanager, on the data center branches only
-- `modprobe`: nvidia-modprobe
-- `settingsVersion`, `persistencedVersion`, `fabricmanagerVersion`, `modprobeVersion`: the version each tool was built from
+These names exist only while `config.allowAliases` is on, which is the default.
+The release and eval configurations turn it off, so the release walk never sees them.
+
+Hydra builds the free components under `pkgs.nvidiaPackages` (such as `.modprobe` and `.persistenced`) and the open kernel modules under `linuxPackages.nvidiaModules`.
+Unfree driver packages are excluded.
+`linuxPackages.nvidiaModules` exists so the release walk finds the modules, while `linuxPackages.nvidiaPackages` is the interface and reuses the same userspace derivations.
+
+`nvidiaPackages.mkDriver` builds a branch that is not in nixpkgs.
 
 ## Add or update a driver in nixpkgs
 
@@ -39,7 +50,8 @@ Add an entry to `default.nix`, or change the hashes of an existing one:
 
 ```nix
 {
-  production = generic {
+  production = mkBranch {
+    branch = "production";
     version = "595.104.02";
     sha256_64bit = "sha256-...";
     sha256_aarch64 = "sha256-...";
@@ -58,7 +70,10 @@ The rest are optional and select the sources a branch ships:
 - `sha256_32bit` adds the i686 driver archive.
   Drivers older than 391 need it.
 - `sha256_aarch64` adds the aarch64 driver archive.
-- `openSha256` enables the open kernel modules.
+- `openSha256` or `openSrc` enables the open kernel modules; set one or the other, not both.
+  Use `openSha256` to fetch the matching tag through `fetchFromGithubOrNvidia`.
+  Use `openSrc` to supply a pre-fetched source tree directly, as `legacy_580` does for the `580-linux-compat` branch.
+  With `openSrc`, `patches` is not rewritten for `open`; pass open-module patches through `patchesOpen`.
 - `settingsSha256` and `persistencedSha256` are needed unless `useSettings = false` or `usePersistenced = false`.
   Both tools are on by default.
   `fabricmanagerSha256` is only used with `useFabricmanager = true`, which the data center entries set.
@@ -66,14 +81,14 @@ The rest are optional and select the sources a branch ships:
 - `url` overrides the binary driver URL instead of deriving it from `version`.
   `vulkan_beta` and the data center drivers use it.
 
-The `open`, `modprobe`, `settings` and `persistenced` sources go through `fetchFromGithubOrNvidia`: the GitHub archive is tried first, the NVIDIA-hosted tarball is the fallback, and one hash covers both.
+Unless a branch sets `openSrc`, the `open`, `modprobe`, `settings` and `persistenced` sources go through `fetchFromGithubOrNvidia`: the GitHub archive is tried first, the NVIDIA-hosted tarball is the fallback, and one hash covers both.
 The open kernel module source removes `.github` and `CHANGELOG.md` in `postFetch` before hashing, because the two archives do not ship the same files.
 The binary driver and fabricmanager archive use a plain `fetchurl`.
 
 A version change changes the hashes.
 Update them with the helper script in `maintainers/scripts/nvidia-source-hashes`, or by building and reading the mismatch error (see [Get and check hashes](#get-and-check-hashes)).
 
-Adding a legacy driver also means adding a `nvidia_x11_legacy*` alias in `pkgs/top-level/linux-kernels.nix`.
+Adding a legacy driver also means adding a `nvidia_x11_legacy*` entry to the old-name map in `pkgs/top-level/linux-kernels.nix`, so the old name warns with the replacement.
 
 ## Get and check hashes
 
@@ -110,7 +125,7 @@ Pass `--strict` to treat it as a failure.
 
 ## Use a custom driver version in your configuration
 
-Call `mkDriver` from the kernel's package set so the kernel modules match your kernel:
+Call `mkDriver` from the kernel's own package set so that the kernel modules come from the same sources:
 
 ```nix
 { config, ... }:
@@ -124,6 +139,9 @@ Call `mkDriver` from the kernel's package set so the kernel modules match your k
     persistencedSha256 = "";
     modprobeSha256 = "";
   };
+
+  # `hardware.nvidia.kernelModules` follows automatically, looking the branch
+  # up in `config.boot.kernelPackages.nvidiaPackages`.
 }
 ```
 
@@ -143,4 +161,4 @@ Repeat for each component your configuration builds.
 
 The single `openSha256` must match both the GitHub archive and the NVIDIA-hosted tarball.
 
-`hardware.nvidia.open` selects the open kernel modules from the driver package.
+`hardware.nvidia.open` selects the open kernel modules, which `hardware.nvidia.kernelModules` then picks up from the branch.
diff --git a/pkgs/os-specific/linux/nvidia-x11/binaries.nix b/pkgs/os-specific/linux/nvidia-x11/binaries.nix
index 751f54ad2bfb..5c76804bc6f6 100644
--- a/pkgs/os-specific/linux/nvidia-x11/binaries.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/binaries.nix
@@ -2,7 +2,6 @@
   # Package dependencies
   lib,
   stdenv,
-  which,
   jq,
   pkgs,
   pkgsi686Linux,
@@ -10,17 +9,16 @@
   src,
   # Whether to build only userspace libraries (without bin/firmware outputs)
   libsOnly,
-  # don't include the bundled 32-bit libraries on 64-bit platforms,
-  # even if it's in downloaded binary
-  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux",
+  # Set when the installer ships the 32-bit libraries itself, so no separate
+  # i686 build is needed. generic.nix decides it, as it fetches the archive.
+  i686bundled,
   # 32 bit libs only version of this package
   lib32,
-  # Whether to extract the GSP firmware; datacenter drivers and open
-  # kernel module builds need it
-  firmware ? openSha256 != null || useFabricmanager,
-  # Hash for open kernel modules; if non-null, allows building
-  # without accepting the proprietary license
-  openSha256,
+  # Whether to build the `firmware` output holding the extracted GSP firmware.
+  # On for branches with open kernel module sources or fabricmanager.
+  firmware ? hasOpen || useFabricmanager,
+  # Whether the branch ships open kernel module sources.
+  hasOpen,
   # Driver version and sources
   version,
   sha256_32bit,
@@ -67,8 +65,6 @@ let
       ]
     );
 
-  i686bundled = lib.versionAtLeast version "391" && !disable32Bit;
-
   libPath = libPathFor pkgs;
   libPath32 = lib.optionalString i686bundled (libPathFor pkgsi686Linux);
 
@@ -101,18 +97,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit libPath libPath32;
 
-  nativeBuildInputs = [
-    jq
-  ]
-  # Drivers older than 530 need `which` in the build, see
-  # https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3064133935
-  ++ lib.optional (lib.versionOlder version "530") [ which ];
+  nativeBuildInputs = [ jq ];
 
   passthru = {
     compressFirmware = false;
     ibtSupport = ibtSupport || (lib.versionAtLeast version "530");
   }
-  // lib.optionalAttrs (!i686bundled) {
+  // lib.optionalAttrs (!i686bundled && lib32 != null) {
     inherit lib32;
   };
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 0fbea1c2befc..264118b50b49 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -1,324 +1,332 @@
 {
   lib,
-  callPackage,
+  newScope,
+  stdenv,
   fetchFromGitHub,
   fetchgit,
   fetchpatch,
-  stdenv,
-  pkgsi686Linux,
-  kernel,
   replaceVars,
+  # Set when `linuxPackages` instantiates this, the only place the kernel modules are built.
+  kernel ? null,
+  # The kernel's common make flags, needed by the module build and passed only with `kernel`.
+  kernelModuleMakeFlags ? [ ],
 }:
 
-let
-  generic = callPackage ./generic.nix;
+lib.makeScope newScope (
+  self:
+  let
+    generic = self.callPackage ./generic.nix;
 
-  selectHighestVersion = a: b: if lib.versionOlder a.version b.version then b else a;
-in
-rec {
-  mkDriver = generic;
+    mkBranch = args: lib.recurseIntoAttrs (generic (args // { inherit kernel kernelModuleMakeFlags; }));
 
-  # Official Unix Drivers - https://www.nvidia.com/en-us/drivers/unix/
-  # Branch/Maturity data - http://people.freedesktop.org/~aplattner/nvidia-versions.txt
+    selectHighestVersion = a: b: if lib.versionOlder a.version b.version then b else a;
+  in
+  {
+    mkDriver = mkBranch;
 
-  # Policy: use the highest stable version as the default (on our master).
-  stable = if stdenv.hostPlatform.system == "i686-linux" then legacy_390 else production;
+    # Derived from `self`, so adding a branch above is enough. Skipped while
+    # filtering, since reading it would recurse.
+    branches = builtins.filter (name: name != "branches" && self.${name} ? branch) (
+      builtins.attrNames self
+    );
 
-  latest = selectHighestVersion production new_feature;
+    # Official Unix Drivers - https://www.nvidia.com/en-us/drivers/unix/
+    # Branch/Maturity data - http://people.freedesktop.org/~aplattner/nvidia-versions.txt
 
-  bleeding_edge = selectHighestVersion latest beta;
+    # Policy: use the highest stable version as the default (on our master).
+    stable = if stdenv.hostPlatform.system == "i686-linux" then self.legacy_390 else self.production;
 
-  production = generic {
-    version = "620.85.02";
-    sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
-    sha256_aarch64 = "sha256-h30YwEDEoCJG7wpY3zQ9xgajWTrbn8NCvEnm/Tb4vfI=";
-    openSha256 = "sha256-zSUiGs3gZfi86agNlIcOMeLKa3xCzpwfVaIunoqRIAw=";
-    settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
-    persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
-    modprobeSha256 = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
-  };
+    latest = selectHighestVersion self.production self.new_feature;
 
-  new_feature = generic {
-    version = "615.78.08";
-    sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
-    sha256_aarch64 = "sha256-UHYBE1AYHoGgMfD9AS/jX+S+N8eCDWUft6qolK9Eejc=";
-    openSha256 = "sha256-4HMf9lyCUU4FkpHyiUkk4cmiCSm/pu5eAccTSRz3AjY=";
-    settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
-    persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
-    modprobeSha256 = "sha256-ZAcooGeOaF3JQ4fzVG3SH7UE5skd/xzt/dGWEPuR4K4=";
-  };
+    bleeding_edge = selectHighestVersion self.latest self.beta;
 
-  beta = generic {
-    version = "595.45.04";
-    sha256_64bit = "sha256-zUllSSRsuio7dSkcbBTuxF+dN12d6jEPE0WgGvVOj14=";
-    sha256_aarch64 = "sha256-jl6lQWsgF6ya22sAhYPpERJ9r+wjnWzbGnINDpUMzsk=";
-    openSha256 = "sha256-zkNIsepBEgDwlw0GvSB0CoZk3Zozsv6peqprs62U3rU=";
-    settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
-    persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
-    modprobeSha256 = "sha256-DDeSu6R1JsUux77LfsrAVBTwW6MPu6P1v8W4o2VCN2g=";
-  };
+    production = mkBranch {
+      branch = "production";
+      version = "620.85.02";
+      sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
+      sha256_aarch64 = "sha256-h30YwEDEoCJG7wpY3zQ9xgajWTrbn8NCvEnm/Tb4vfI=";
+      openSha256 = "sha256-zSUiGs3gZfi86agNlIcOMeLKa3xCzpwfVaIunoqRIAw=";
+      settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
+      persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
+      modprobeSha256 = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
+    };
 
-  # Vulkan developer beta driver
-  # See here for more information: https://developer.nvidia.com/vulkan-driver
-  vulkan_beta = generic rec {
-    version = "621.73.07";
-    persistencedVersion = "620.85.02";
-    settingsVersion = "620.85.02";
-    modprobeVersion = "620.85.02";
-    sha256_64bit = "sha256-1RiQRR6VT0p86YdRQ1eIPeMWhPd/2TYB+z+0NhcRIbA=";
-    sha256_aarch64 = "sha256-rV0t6AfxTx2ABZAPHT72NFM1QctmQqSfl8iiVOeSBh8=";
-    openSha256 = "sha256-r1/CXnBikyvi1Jw/9ixTL+XMygnxI4401cg6l/6PNMI=";
-    settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
-    persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
-    modprobeSha256 = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
-    url = "https://developer.nvidia.com/downloads/assets/gameworks/downloads/secure/Vulkan_Beta_Drivers/NVIDIA-Linux-${stdenv.hostPlatform.parsed.cpu.name}-${version}.run";
-  };
+    new_feature = mkBranch {
+      branch = "new_feature";
+      version = "615.78.08";
+      sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
+      sha256_aarch64 = "sha256-UHYBE1AYHoGgMfD9AS/jX+S+N8eCDWUft6qolK9Eejc=";
+      openSha256 = "sha256-4HMf9lyCUU4FkpHyiUkk4cmiCSm/pu5eAccTSRz3AjY=";
+      settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
+      persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
+      modprobeSha256 = "sha256-ZAcooGeOaF3JQ4fzVG3SH7UE5skd/xzt/dGWEPuR4K4=";
+    };
 
-  # data center driver compatible with current default cudaPackages
-  dc = dc_580;
+    beta = mkBranch {
+      branch = "beta";
+      version = "595.45.04";
+      sha256_64bit = "sha256-zUllSSRsuio7dSkcbBTuxF+dN12d6jEPE0WgGvVOj14=";
+      sha256_aarch64 = "sha256-jl6lQWsgF6ya22sAhYPpERJ9r+wjnWzbGnINDpUMzsk=";
+      openSha256 = "sha256-zkNIsepBEgDwlw0GvSB0CoZk3Zozsv6peqprs62U3rU=";
+      settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
+      persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
+      modprobeSha256 = "sha256-DDeSu6R1JsUux77LfsrAVBTwW6MPu6P1v8W4o2VCN2g=";
+    };
 
-  dc_590 = generic rec {
-    version = "590.48.01";
-    url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
-    sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
-    persistencedSha256 = "sha256-wsNeuw7IaY6Qc/i/AzT/4N82lPjkwfrhxidKWUtcwW8=";
-    modprobeSha256 = "sha256-Vtp5FDDmzbwtDe11O0w/S8Mptpp8Li21/gBfJzfE0/g=";
-    fabricmanagerSha256 = "sha256-f/AQ8HrgoqBQyXNrXA/UaI4OMQ9QcjjYWIhr1/5uM74=";
-    openSha256 = "sha256-uGQQkQf1oKkGhOXgJ3IzQX1NkB7cGFcnl0HWuqeN8d4=";
-    useSettings = false;
-    usePersistenced = true;
-    useFabricmanager = true;
-  };
+    # Vulkan developer beta driver
+    # See here for more information: https://developer.nvidia.com/vulkan-driver
+    vulkan_beta = mkBranch rec {
+      branch = "vulkan_beta";
+      version = "621.73.07";
+      persistencedVersion = "620.85.02";
+      settingsVersion = "620.85.02";
+      modprobeVersion = "620.85.02";
+      sha256_64bit = "sha256-1RiQRR6VT0p86YdRQ1eIPeMWhPd/2TYB+z+0NhcRIbA=";
+      sha256_aarch64 = "sha256-rV0t6AfxTx2ABZAPHT72NFM1QctmQqSfl8iiVOeSBh8=";
+      openSha256 = "sha256-r1/CXnBikyvi1Jw/9ixTL+XMygnxI4401cg6l/6PNMI=";
+      settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
+      persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
+      modprobeSha256 = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
+      url = "https://developer.nvidia.com/downloads/assets/gameworks/downloads/secure/Vulkan_Beta_Drivers/NVIDIA-Linux-${stdenv.hostPlatform.parsed.cpu.name}-${version}.run";
+    };
 
-  dc_580 = generic rec {
-    version = "580.196.07";
-    url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
-    sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
-    persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
-    modprobeSha256 = "sha256-75K0+mHQyc+ScZSoBjeK76IcvJUS8sPJ/M7OoUoZfxY=";
-    fabricmanagerSha256 = "sha256-vPpghqaneD4EpmU5MYVVgyVyXLmRfS/scHwuLvr1rQQ=";
-    openSha256 = "sha256-wzv2hJKTHHzJgHVal3qnQeJChpcwgPb07+cMqX4rxi4=";
-    useSettings = false;
-    usePersistenced = true;
-    useFabricmanager = true;
-  };
+    # data center driver compatible with current default cudaPackages
+    dc = self.dc_580;
 
-  dc_570 = generic rec {
-    version = "570.172.08";
-    url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
-    sha256_64bit = "sha256-AlaGfggsr5PXsl+nyOabMWBiqcbHLG4ij617I4xvoX0=";
-    persistencedSha256 = "sha256-x4K0Gp89LdL5YJhAI0AydMRxl6fyBylEnj+nokoBrK8=";
-    modprobeSha256 = "sha256-Sk5ogsasf6DBz0j54dhlqZp7p8swnNnvITkdIudc69k=";
-    fabricmanagerSha256 = "sha256-jSTKzeRVTUcYma1Cb0ajSdXKCi6KzUXCp2OByPSWSR4=";
-    openSha256 = "sha256-bwJQUj7eEM7XMji1bjS8T1Uw3qJtSE+fzZCtBKyHPH0=";
-    useSettings = false;
-    usePersistenced = true;
-    useFabricmanager = true;
-  };
+    dc_590 = mkBranch rec {
+      branch = "dc_590";
+      version = "590.48.01";
+      url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
+      sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
+      persistencedSha256 = "sha256-wsNeuw7IaY6Qc/i/AzT/4N82lPjkwfrhxidKWUtcwW8=";
+      modprobeSha256 = "sha256-Vtp5FDDmzbwtDe11O0w/S8Mptpp8Li21/gBfJzfE0/g=";
+      fabricmanagerSha256 = "sha256-f/AQ8HrgoqBQyXNrXA/UaI4OMQ9QcjjYWIhr1/5uM74=";
+      openSha256 = "sha256-uGQQkQf1oKkGhOXgJ3IzQX1NkB7cGFcnl0HWuqeN8d4=";
+      useSettings = false;
+      usePersistenced = true;
+      useFabricmanager = true;
+    };
 
-  # Update note:
-  # If you add a legacy driver here, also update `top-level/linux-kernels.nix`,
-  # adding to the `nvidia_x11_legacy*` entries.
+    dc_580 = mkBranch rec {
+      branch = "dc_580";
+      version = "580.196.07";
+      url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
+      sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
+      persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
+      modprobeSha256 = "sha256-75K0+mHQyc+ScZSoBjeK76IcvJUS8sPJ/M7OoUoZfxY=";
+      fabricmanagerSha256 = "sha256-vPpghqaneD4EpmU5MYVVgyVyXLmRfS/scHwuLvr1rQQ=";
+      openSha256 = "sha256-wzv2hJKTHHzJgHVal3qnQeJChpcwgPb07+cMqX4rxi4=";
+      useSettings = false;
+      usePersistenced = true;
+      useFabricmanager = true;
+    };
+
+    dc_570 = mkBranch rec {
+      branch = "dc_570";
+      version = "570.172.08";
+      url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
+      sha256_64bit = "sha256-AlaGfggsr5PXsl+nyOabMWBiqcbHLG4ij617I4xvoX0=";
+      persistencedSha256 = "sha256-x4K0Gp89LdL5YJhAI0AydMRxl6fyBylEnj+nokoBrK8=";
+      modprobeSha256 = "sha256-Sk5ogsasf6DBz0j54dhlqZp7p8swnNnvITkdIudc69k=";
+      fabricmanagerSha256 = "sha256-jSTKzeRVTUcYma1Cb0ajSdXKCi6KzUXCp2OByPSWSR4=";
+      openSha256 = "sha256-bwJQUj7eEM7XMji1bjS8T1Uw3qJtSE+fzZCtBKyHPH0=";
+      useSettings = false;
+      usePersistenced = true;
+      useFabricmanager = true;
+    };
 
-  # LTSB supported until Aug 2028
-  legacy_580 =
-    (generic {
+    # Update note:
+    # If you add a legacy driver here, also update `top-level/linux-kernels.nix`,
+    # adding to the `nvidia_x11_legacy*` entries.
+
+    # LTSB supported until Aug 2028
+    legacy_580 = mkBranch {
+      branch = "legacy_580";
       version = "580.196.11";
       sha256_64bit = "sha256-/8mehS0xzA0B0kajU3TI/xgDW0rbMo6tTNBu+HjaxX4=";
       sha256_aarch64 = "sha256-OEmotMtzovJ/jjGL6z+Dm9ClpbVqyS89yykymgvGzAQ=";
-      openSha256 = "sha256-A2N5vzN2ytANW/XN7JxdnGeGK3hl/TTJTwr7NdUPg+E=";
+      # https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/
+      openSrc = fetchFromGitHub {
+        owner = "NVIDIA";
+        repo = "open-gpu-kernel-modules";
+        rev = "f35bc0d0db2bcde87116902f0fe136a095c4df46";
+        hash = "sha256-HpGabVJbFQ/HQbjfKJSlHn2ClV7YeX68u6H+SbJB0T4=";
+      };
       settingsSha256 = "sha256-ofNYUxXGOtC5F1X1C04pd/3JFV931ovWDatkiId9nzA=";
       persistencedSha256 = "sha256-cb0YHUtOg7LCXVzfak6j567DW2SN3tTReFMOL/QT7Zc=";
       modprobeSha256 = "sha256-jGjaZ3Tf9+KBZmNnh1zt2nA1Yr2iih/flc5gaiSqlKU=";
 
-      # Only fixes for proprietary kernel module, open module uses official branch below
+      # Only fixes for proprietary kernel module
       patches = [
         # cherry-pick eeb7ac9945eecec32e048773bdad4763c22b71ad and f2803fc148fc217cd0050cf3c95db48ccbdb4b6d from
         # https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/
         ./legacy580-compat.patch
       ];
-    }).overrideAttrs
-      (
-        old:
-        let
-          # https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/
-          version = "580.196.11.v01";
-          rev = "f35bc0d0db2bcde87116902f0fe136a095c4df46";
-          hash = "sha256-HpGabVJbFQ/HQbjfKJSlHn2ClV7YeX68u6H+SbJB0T4=";
-        in
-        {
-          passthru = old.passthru // {
-            open = old.passthru.open.overrideAttrs {
-              version = "${version}-${kernel.version}";
-              src = fetchFromGitHub {
-                owner = "NVIDIA";
-                repo = "open-gpu-kernel-modules";
-                inherit rev hash;
-              };
-              patches = [ ];
-            };
-          };
-        }
-      );
-
-  # Last one without the bug reported here:
-  # https://bbs.archlinux.org/viewtopic.php?pid=2155426#p2155426
-  legacy_535 = generic {
-    version = "535.288.01";
-    sha256_64bit = "sha256-8gwy/W7NH3BcbfJ5fAwIQlPs9/9I8sNH+Co5YZiC7OE=";
-    sha256_aarch64 = "sha256-2d3RYzU+W4uS6mUvpCNCfoVcAJA/aerNwm7Xbg0YJBo=";
-    openSha256 = "sha256-cepwckGQ7L+HV5B+1vROQfGQKzVeGM0/i6exSnuy2do=";
-    settingsSha256 = "sha256-hN4IWAD/M+th7brbzdBtgOQ2P1QUVrrWITgVGiuCxWw=";
-    persistencedSha256 = "sha256-q061VN6om3UzbpWD7+tJJVgU/e2YCJF4IgEv53qx9ZA=";
-    modprobeSha256 = "sha256-4GYNBKQthFpV3BnFQkUTkElcemssyV0oKGzDzHbSWW0=";
-  };
-
-  # Last one supporting Kepler architecture
-  legacy_470 =
-    let
-      # Updated variant of AUR nvidia-470xx-dkms patches
-      aurPatches = fetchFromGitHub {
-        owner = "joanbm";
-        repo = "nvidia-470xx-linux-mainline";
-        rev = "b68e153b018bb0b5cd4cbd72cb66c84e3b7d18e9";
-        hash = "sha256-iXq5+UO1+Kk2C6wzodXqVeSjKKYV0c4AGtc00UYfeik=";
-      };
-    in
-    generic {
-      version = "470.256.02";
-      sha256_64bit = "sha256-1kUYYt62lbsER/O3zWJo9z6BFowQ4sEFl/8/oBNJsd4=";
-      sha256_aarch64 = "sha256-e+QvE+S3Fv3JRqC9ZyxTSiCu8gJdZXSz10gF/EN6DY0=";
-      settingsSha256 = "sha256-kftQ4JB0iSlE8r/Ze/+UMnwLzn0nfQtqYXBj+t6Aguk=";
-      persistencedSha256 = "sha256-iYoSib9VEdwjOPBP1+Hx5wCIMhW8q8cCHu9PULWfnyQ=";
-      modprobeSha256 = "sha256-x2bMn0Hjb8axAdqhjODFvKR875DhP7R3OiwxI3FVy1M=";
+    };
 
-      patches = map (patch: "${aurPatches}/patches/${patch}") [
-        "0001-Fix-conftest-to-ignore-implicit-function-declaration.patch"
-        "0002-Fix-conftest-to-use-a-short-wchar_t.patch"
-        "0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch"
-        "kernel-6.10.patch"
-        "kernel-6.12.patch"
-        "nvidia-470xx-fix-gcc-15.patch"
-        "nvidia-470xx-fix-linux-6.13.patch"
-        "nvidia-470xx-fix-linux-6.14.patch"
-        "nvidia-470xx-fix-linux-6.15.patch"
-        "nvidia-470xx-fix-linux-6.17.patch"
-        "nvidia-470xx-fix-linux-6.19-part1.patch"
-        "nvidia-470xx-fix-linux-6.19-part2.patch"
-        "nvidia-470xx-fix-linux-7.0.patch"
-        "nvidia-470xx-fix-linux-7.2-part1.patch"
-        "nvidia-470xx-fix-linux-7.2-part2.patch"
-        "nvidia-470xx-fix-linux-7.2-part3.patch"
-        "nvidia-470xx-fix-linux-7.3.patch"
-      ];
-      patchFlags = [
-        "-p1"
-        "--directory=kernel"
-      ];
+    # Last one without the bug reported here:
+    # https://bbs.archlinux.org/viewtopic.php?pid=2155426#p2155426
+    legacy_535 = mkBranch {
+      branch = "legacy_535";
+      version = "535.288.01";
+      sha256_64bit = "sha256-8gwy/W7NH3BcbfJ5fAwIQlPs9/9I8sNH+Co5YZiC7OE=";
+      sha256_aarch64 = "sha256-2d3RYzU+W4uS6mUvpCNCfoVcAJA/aerNwm7Xbg0YJBo=";
+      openSha256 = "sha256-cepwckGQ7L+HV5B+1vROQfGQKzVeGM0/i6exSnuy2do=";
+      settingsSha256 = "sha256-hN4IWAD/M+th7brbzdBtgOQ2P1QUVrrWITgVGiuCxWw=";
+      persistencedSha256 = "sha256-q061VN6om3UzbpWD7+tJJVgU/e2YCJF4IgEv53qx9ZA=";
+      modprobeSha256 = "sha256-4GYNBKQthFpV3BnFQkUTkElcemssyV0oKGzDzHbSWW0=";
     };
 
-  # Last one supporting x86
-  legacy_390 =
-    let
-      # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms
-      aurPatches = fetchgit {
-        url = "https://aur.archlinux.org/nvidia-390xx-utils.git";
-        rev = "2df85fee07fffc9a889c3dde21899ef209ac2d55";
-        hash = "sha256-pWEH0GFuSD8rUafcg2weDFeOMqGrS437hUijOUMFz4k=";
+    # Last one supporting Kepler architecture
+    legacy_470 =
+      let
+        # Updated variant of AUR nvidia-470xx-dkms patches
+        aurPatches = fetchFromGitHub {
+          owner = "joanbm";
+          repo = "nvidia-470xx-linux-mainline";
+          rev = "b68e153b018bb0b5cd4cbd72cb66c84e3b7d18e9";
+          hash = "sha256-iXq5+UO1+Kk2C6wzodXqVeSjKKYV0c4AGtc00UYfeik=";
+        };
+      in
+      mkBranch {
+        branch = "legacy_470";
+        version = "470.256.02";
+        sha256_64bit = "sha256-1kUYYt62lbsER/O3zWJo9z6BFowQ4sEFl/8/oBNJsd4=";
+        sha256_aarch64 = "sha256-e+QvE+S3Fv3JRqC9ZyxTSiCu8gJdZXSz10gF/EN6DY0=";
+        settingsSha256 = "sha256-kftQ4JB0iSlE8r/Ze/+UMnwLzn0nfQtqYXBj+t6Aguk=";
+        persistencedSha256 = "sha256-iYoSib9VEdwjOPBP1+Hx5wCIMhW8q8cCHu9PULWfnyQ=";
+        modprobeSha256 = "sha256-x2bMn0Hjb8axAdqhjODFvKR875DhP7R3OiwxI3FVy1M=";
+
+        patches = map (patch: "${aurPatches}/patches/${patch}") [
+          "0001-Fix-conftest-to-ignore-implicit-function-declaration.patch"
+          "0002-Fix-conftest-to-use-a-short-wchar_t.patch"
+          "0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch"
+          "kernel-6.10.patch"
+          "kernel-6.12.patch"
+          "nvidia-470xx-fix-gcc-15.patch"
+          "nvidia-470xx-fix-linux-6.13.patch"
+          "nvidia-470xx-fix-linux-6.14.patch"
+          "nvidia-470xx-fix-linux-6.15.patch"
+          "nvidia-470xx-fix-linux-6.17.patch"
+          "nvidia-470xx-fix-linux-6.19-part1.patch"
+          "nvidia-470xx-fix-linux-6.19-part2.patch"
+          "nvidia-470xx-fix-linux-7.0.patch"
+          "nvidia-470xx-fix-linux-7.2-part1.patch"
+          "nvidia-470xx-fix-linux-7.2-part2.patch"
+          "nvidia-470xx-fix-linux-7.2-part3.patch"
+          "nvidia-470xx-fix-linux-7.3.patch"
+        ];
+        patchFlags = [
+          "-p1"
+          "--directory=kernel"
+        ];
       };
-    in
-    generic {
-      version = "390.157";
-      sha256_32bit = "sha256-VdZeCkU5qct5YgDF8Qgv4mP7CVHeqvlqnP/rioD3B5k=";
-      sha256_64bit = "sha256-W+u8puj+1da52BBw+541HxjtxTSVJVPL3HHo/QubMoo=";
-      settingsSha256 = "sha256-uJZO4ak/w/yeTQ9QdXJSiaURDLkevlI81de0q4PpFpw=";
-      persistencedSha256 = "sha256-NuqUQbVt80gYTXgIcu0crAORfsj9BCRooyH3Gp1y1ns=";
-      modprobeSha256 = "sha256-RxFTC1Nc8f6Gzlvllsa4QGwNurfOocvC4QC4gPYO3lY=";
 
-      patches = map (patch: "${aurPatches}/${patch}") [
-        "kernel-4.16+-memory-encryption.patch"
-        "kernel-6.2.patch"
-        "kernel-6.3.patch"
-        "kernel-6.4.patch"
-        "kernel-6.5.patch"
-        "kernel-6.6.patch"
-        "kernel-6.8.patch"
-        "gcc-14.patch"
-        "kernel-6.10.patch"
-        "kernel-6.12.patch"
-        "kernel-6.13.patch"
-        "kernel-6.14.patch"
-        "gcc-15.patch"
-        "kernel-6.15.patch"
-        "kernel-6.17.patch"
-        "kernel-6.19.patch"
-        "kernel-6.18-nv_workqueue_flush.patch"
-        "kernel-7.0.patch"
-      ];
-      brokenAbove = "7.2";
+    # Last one supporting x86
+    legacy_390 =
+      let
+        # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms
+        aurPatches = fetchgit {
+          url = "https://aur.archlinux.org/nvidia-390xx-utils.git";
+          rev = "2df85fee07fffc9a889c3dde21899ef209ac2d55";
+          hash = "sha256-pWEH0GFuSD8rUafcg2weDFeOMqGrS437hUijOUMFz4k=";
+        };
+      in
+      mkBranch {
+        branch = "legacy_390";
+        version = "390.157";
+        sha256_32bit = "sha256-VdZeCkU5qct5YgDF8Qgv4mP7CVHeqvlqnP/rioD3B5k=";
+        sha256_64bit = "sha256-W+u8puj+1da52BBw+541HxjtxTSVJVPL3HHo/QubMoo=";
+        settingsSha256 = "sha256-uJZO4ak/w/yeTQ9QdXJSiaURDLkevlI81de0q4PpFpw=";
+        persistencedSha256 = "sha256-NuqUQbVt80gYTXgIcu0crAORfsj9BCRooyH3Gp1y1ns=";
+        modprobeSha256 = "sha256-RxFTC1Nc8f6Gzlvllsa4QGwNurfOocvC4QC4gPYO3lY=";
 
-      # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
-      # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
-      # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
-      postInstall = ''
-        mv $out/lib/tls/* $out/lib
-        rmdir $out/lib/tls
-      '';
-    };
+        patches = map (patch: "${aurPatches}/${patch}") [
+          "kernel-4.16+-memory-encryption.patch"
+          "kernel-6.2.patch"
+          "kernel-6.3.patch"
+          "kernel-6.4.patch"
+          "kernel-6.5.patch"
+          "kernel-6.6.patch"
+          "kernel-6.8.patch"
+          "gcc-14.patch"
+          "kernel-6.10.patch"
+          "kernel-6.12.patch"
+          "kernel-6.13.patch"
+          "kernel-6.14.patch"
+          "gcc-15.patch"
+          "kernel-6.15.patch"
+          "kernel-6.17.patch"
+          "kernel-6.19.patch"
+          "kernel-6.18-nv_workqueue_flush.patch"
+          "kernel-7.0.patch"
+        ];
+        brokenFrom = "7.2";
 
-  legacy_340 =
-    let
-      # Source corresponding to https://aur.archlinux.org/packages/nvidia-340xx-dkms
-      aurPatches = fetchFromGitHub {
-        owner = "archlinux-jerry";
-        repo = "nvidia-340xx";
-        rev = "09154c494dbaa6368bf85c24d1d07956a4bf789a";
-        hash = "sha256-O6UaPV03c0XcN5F5yIGXDb0fBfhtAIzuj/PbKeSMjmg=";
+        # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
+        # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
+        # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
+        postInstall = ''
+          mv $out/lib/tls/* $out/lib
+          rmdir $out/lib/tls
+        '';
       };
-      patchset = [
-        "0001-kernel-5.7.patch"
-        "0002-kernel-5.8.patch"
-        "0003-kernel-5.9.patch"
-        "0004-kernel-5.10.patch"
-        "0005-kernel-5.11.patch"
-        "0006-kernel-5.14.patch"
-        "0007-kernel-5.15.patch"
-        "0008-kernel-5.16.patch"
-        "0009-kernel-5.17.patch"
-        "0010-kernel-5.18.patch"
-        "0011-kernel-6.0.patch"
-        "0012-kernel-6.2.patch"
-        "0013-kernel-6.3.patch"
-        "0014-kernel-6.5.patch"
-        "0015-kernel-6.6.patch"
-        "0016-kernel-6.8.patch"
-        "0017-gcc-14.patch"
-        "0018-gcc-15.patch"
-        "0019-kernel-6.15.patch"
-      ];
-    in
-    generic {
-      version = "340.108";
-      sha256_32bit = "sha256-IDKq1hLZ868a7Pl5z9/kI9eap2kp74v406QDB29QfMo=";
-      sha256_64bit = "sha256-xnHU8bfAm8GvB5uYtEetsG1wSwT4AvcEWmEfpQEztxs=";
-      settingsSha256 = "sha256-ZPgdw7Rn3dj51veJVxFF9Xody/p2q8ymt+FW4JhMon4=";
-      persistencedSha256 = "sha256-dtq9L9hUTsCaVlHpkToBkhn+MRsj4Vqj8eH1aoftpKs=";
-      modprobeSha256 = "sha256-aEVCKYliPCk8SJybZ/wcgU8bppmx7tlAUuOaAQqJgeQ=";
-      useGLVND = false;
 
-      brokenAbove = "6.19";
-      patches = map (patch: "${aurPatches}/${patch}") patchset ++ [
-        (replaceVars ./legacy340-for-nix-kernel-modules.patch {
-          inherit (builtins) storeDir;
-        })
-      ];
+    legacy_340 =
+      let
+        # Source corresponding to https://aur.archlinux.org/packages/nvidia-340xx-dkms
+        aurPatches = fetchFromGitHub {
+          owner = "archlinux-jerry";
+          repo = "nvidia-340xx";
+          rev = "09154c494dbaa6368bf85c24d1d07956a4bf789a";
+          hash = "sha256-O6UaPV03c0XcN5F5yIGXDb0fBfhtAIzuj/PbKeSMjmg=";
+        };
+        patchset = [
+          "0001-kernel-5.7.patch"
+          "0002-kernel-5.8.patch"
+          "0003-kernel-5.9.patch"
+          "0004-kernel-5.10.patch"
+          "0005-kernel-5.11.patch"
+          "0006-kernel-5.14.patch"
+          "0007-kernel-5.15.patch"
+          "0008-kernel-5.16.patch"
+          "0009-kernel-5.17.patch"
+          "0010-kernel-5.18.patch"
+          "0011-kernel-6.0.patch"
+          "0012-kernel-6.2.patch"
+          "0013-kernel-6.3.patch"
+          "0014-kernel-6.5.patch"
+          "0015-kernel-6.6.patch"
+          "0016-kernel-6.8.patch"
+          "0017-gcc-14.patch"
+          "0018-gcc-15.patch"
+          "0019-kernel-6.15.patch"
+        ];
+      in
+      mkBranch {
+        branch = "legacy_340";
+        version = "340.108";
+        sha256_32bit = "sha256-IDKq1hLZ868a7Pl5z9/kI9eap2kp74v406QDB29QfMo=";
+        sha256_64bit = "sha256-xnHU8bfAm8GvB5uYtEetsG1wSwT4AvcEWmEfpQEztxs=";
+        settingsSha256 = "sha256-ZPgdw7Rn3dj51veJVxFF9Xody/p2q8ymt+FW4JhMon4=";
+        persistencedSha256 = "sha256-dtq9L9hUTsCaVlHpkToBkhn+MRsj4Vqj8eH1aoftpKs=";
+        modprobeSha256 = "sha256-aEVCKYliPCk8SJybZ/wcgU8bppmx7tlAUuOaAQqJgeQ=";
+        useGLVND = false;
 
-      # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
-      # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
-      # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
-      postInstall = ''
-        mv $out/lib/tls/* $out/lib
-        rmdir $out/lib/tls
-      '';
-    };
-}
+        brokenFrom = "6.19";
+        patches = map (patch: "${aurPatches}/${patch}") patchset ++ [
+          (replaceVars ./legacy340-for-nix-kernel-modules.patch {
+            inherit (builtins) storeDir;
+          })
+        ];
+
+        # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
+        # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
+        # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
+        postInstall = ''
+          mv $out/lib/tls/* $out/lib
+          rmdir $out/lib/tls
+        '';
+      };
+  }
+)
diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index 8b10f04b0b67..7081d2fb70c3 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -6,9 +6,9 @@
   zlib,
   glibc,
   versionCheckHook,
-  platforms,
   version,
   hash,
+  supportedPlatforms,
 }:
 
 let
@@ -89,8 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.nvidia.com/object/unix.html";
     description = "Fabricmanager daemon for NVLink initialization and control";
     license = lib.licenses.unfreeRedistributable;
+    platforms = supportedPlatforms;
     mainProgram = "nv-fabricmanager";
     maintainers = with lib.maintainers; [ edwtjo ];
-    inherit platforms;
   };
 })
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index f67697af577d..526c316bd8c6 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -1,23 +1,37 @@
 {
   # Package dependencies
   lib,
+  stdenv,
+  config,
   runCommandLocal,
   patchutils,
   callPackage,
-  kernel,
   pkgsi686Linux,
   fetchzip,
   fetchFromGitHub,
 
   libsOnly ? false,
+  # Older drivers take their 32-bit libraries from a separate i686 archive,
+  # which a host without 32-bit x86 support does not fetch.
+  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux",
   # Driver version and sources
   version,
+  # Name of this driver branch, shared with the kernel modules built from the
+  # same sources.
+  branch ? version,
+  # Only set from `linuxPackages`, where the same driver builds its kernel modules.
+  kernel ? null,
+  # The kernel's common make flags, needed by the module build and passed only with `kernel`.
+  kernelModuleMakeFlags ? [ ],
   url ? null,
   sha256_32bit ? null,
   sha256_64bit,
   sha256_aarch64 ? null,
   openSha256 ? null,
-  # Passthru package hashes and versions
+  # Pre-fetched open kernel module source tree, used instead of `openSha256`
+  # when a branch cannot use the default `fetchFromGithubOrNvidia` fetch.
+  openSrc ? null,
+  # Hashes and versions of the companion packages
   settingsSha256 ? null,
   settingsVersion ? version,
   persistencedSha256 ? null,
@@ -47,211 +61,300 @@
   postInstall ? null,
   # Kernel modules from these sources do not build against this kernel version
   # or newer. The userspace libraries have no such limit.
-  brokenAbove ? null,
+  brokenFrom ? null,
 }:
 
 assert useSettings -> settingsSha256 != null;
 assert usePersistenced -> persistencedSha256 != null;
 assert useFabricmanager -> fabricmanagerSha256 != null;
 assert useFabricmanager -> !useSettings;
+assert openSha256 == null || openSrc == null;
+# `makeExtensible` keeps the throwing names below lazy; `makeScope`'s bound
+# `callPackage` would force every member.
 
-let
-  # The installer is a Makeself archive that both the userspace build and the
-  # kernel module build read, so it is unpacked once, for each platform.
-  installerArgs = {
+lib.makeExtensible (
+  self:
+  let
+    nvidiaDriver = self.driver;
+
+    # The old member spellings of a branch: the driver's outputs, plus the
+    # 32-bit libraries, which are an output where the archive carries them and
+    # a `passthru` member elsewhere. Like ./binaries.nix's `outputs`, this is
+    # derived from the branch's parameters instead of probed on `nvidiaDriver`:
+    # probing would force the driver, and with it this scope, while the scope
+    # is being built, which Nix rejects as infinite recursion.
+    hasOpen = openSha256 != null || openSrc != null;
+
+    driverAliases = [
+      "out"
+    ]
+    ++ lib.optionals (!libsOnly) [ "bin" ]
+    ++ lib.optionals (!libsOnly && (hasOpen || useFabricmanager)) [ "firmware" ]
+    ++ lib.optional (!disable32Bit) "lib32";
+
+    modulesBroken = brokenFrom != null && kernel.kernelAtLeast brokenFrom;
+
+    # The installer is a Makeself archive that both the userspace build and the
+    # kernel module build read, so it is unpacked once, for each platform.
+    installerArgs = {
+      inherit
+        version
+        url
+        sha256_32bit
+        sha256_64bit
+        sha256_aarch64
+        hasOpen
+        ;
+    };
+
+    # Drivers from 391 on carry the 32-bit libraries in their own archive;
+    # older ones come from a separate i686 archive, fetched as its own source.
+    i686bundled = lib.versionAtLeast version "391" && !disable32Bit;
+
+    fetchFromGithubOrNvidia =
+      {
+        owner,
+        repo,
+        tag,
+        nvrepo ? repo,
+        nvext ? "bz2",
+        ...
+      }@fetchArgs:
+      let
+        fetchArgs' = removeAttrs fetchArgs [
+          "owner"
+          "repo"
+          "tag"
+          "nvrepo"
+          "nvext"
+        ];
+        baseUrl = "https://github.com/${owner}/${repo}";
+      in
+      fetchzip (
+        fetchArgs'
+        // {
+          urls = [
+            "${baseUrl}/archive/${tag}.tar.gz"
+            "https://download.nvidia.com/XFree86/${nvrepo}/${nvrepo}-${tag}.tar.${nvext}"
+          ];
+          # github and nvidia use different compression algorithms,
+          # use an invalid file extension to force detection.
+          extension = "tar.??";
+          # do not try to retry 4xx errors
+          curlOptsList = [ "--no-retry-all-errors" ];
+        }
+      );
+
+    # Rewrites patches meant for the kernel/* folder structure to kernel-open/*
+    rewritePatch =
+      { from, to }:
+      patch:
+      runCommandLocal (baseNameOf patch)
+        {
+          inherit patch;
+          nativeBuildInputs = [ patchutils ];
+        }
+        ''
+          lsdiff \
+            -p1 -i ${from}/'*' \
+            "$patch" \
+          | sort -u | sed -e 's/[*?]/\\&/g' \
+          | xargs -I{} \
+            filterdiff \
+            --include={} \
+            --strip=2 \
+            --addoldprefix=a/${to}/ \
+            --addnewprefix=b/${to}/ \
+            --clean "$patch" > "$out"
+        '';
+  in
+  {
     inherit
+      branch
       version
-      url
-      sha256_32bit
-      sha256_64bit
-      sha256_aarch64
-      openSha256
+      ibtSupport
+      useGLVND
+      useProfiles
       ;
-  };
 
-  modulesBroken = brokenAbove != null && kernel.kernelAtLeast brokenAbove;
+    # Unpacked installer archive, exposed as a member so the proprietary kernel
+    # module build reads the same tree and the hash verifier in
+    # `maintainers/scripts/` finds the archive URLs on `.src`.
+    installer = callPackage ./installer.nix installerArgs;
 
-  fetchFromGithubOrNvidia =
-    {
-      owner,
-      repo,
-      tag,
-      nvrepo ? repo,
-      nvext ? "bz2",
-      ...
-    }@fetchArgs:
-    let
-      fetchArgs' = removeAttrs fetchArgs [
-        "owner"
-        "repo"
-        "tag"
-        "nvrepo"
-        "nvext"
-      ];
-      baseUrl = "https://github.com/${owner}/${repo}";
-    in
-    fetchzip (
-      fetchArgs'
-      // {
-        urls = [
-          "${baseUrl}/archive/${tag}.tar.gz"
-          "https://download.nvidia.com/XFree86/${nvrepo}/${nvrepo}-${tag}.tar.${nvext}"
-        ];
-        # github and nvidia use different compression algorithms,
-        # use an invalid file extension to force detection.
-        extension = "tar.??";
-        # do not try to retry 4xx errors
-        curlOptsList = [ "--no-retry-all-errors" ];
-      }
-    );
+    driver =
+      let
+        # Driver arguments shared between the main build and the i686 lib32 build
+        driverArgs = {
+          inherit
+            version
+            sha256_32bit
+            sha256_aarch64
+            hasOpen
+            useGLVND
+            useProfiles
+            useFabricmanager
+            ibtSupport
+            prePatch
+            postPatch
+            patchFlags
+            patches
+            preInstall
+            postInstall
+            i686bundled
+            ;
+        };
 
-  # Rewrites patches meant for the kernel/* folder structure to kernel-open/*
-  rewritePatch =
-    { from, to }:
-    patch:
-    runCommandLocal (baseNameOf patch)
-      {
-        inherit patch;
-        nativeBuildInputs = [ patchutils ];
-      }
-      ''
-        lsdiff \
-          -p1 -i ${from}/'*' \
-          "$patch" \
-        | sort -u | sed -e 's/[*?]/\\&/g' \
-        | xargs -I{} \
-          filterdiff \
-          --include={} \
-          --strip=2 \
-          --addoldprefix=a/${to}/ \
-          --addnewprefix=b/${to}/ \
-          --clean "$patch" > "$out"
-      '';
+        # 32-bit libraries taken from the separate i686 archive, since the
+        # driver's own archive has none. Only on hosts that build i686, which
+        # rules out aarch64.
+        driverLib32 =
+          if i686bundled || disable32Bit then
+            null
+          else
+            pkgsi686Linux.callPackage ./binaries.nix (
+              driverArgs
+              // {
+                src = self.installer32;
+                libsOnly = true;
+                lib32 = null;
+                firmware = false;
+              }
+            );
+      in
+      # Extracts the libraries, binaries and firmware from the installer
+      callPackage ./binaries.nix (
+        driverArgs
+        // {
+          src = self.installer;
+          inherit libsOnly;
+          lib32 = if driverLib32 == null then null else driverLib32.out;
+        }
+      );
+
+    settings =
+      if useSettings then
+        (if settings32Bit then pkgsi686Linux.callPackage else callPackage) ./settings.nix {
+          version = settingsVersion;
+          hash = settingsSha256;
+          withGtk2 = preferGtk2;
+          withGtk3 = !preferGtk2;
+          inherit fetchFromGithubOrNvidia useProfiles;
+          supportedPlatforms = nvidiaDriver.meta.platforms;
+        }
+      else
+        null;
 
-  # The main build: extracts libraries, binaries, kernel module sources
-  # and firmware from the NVIDIA driver installer.
-  nvidiaDriver =
-    let
-      # Driver arguments shared between the main build and the i686 lib32 build
-      driverArgs = {
-        inherit
-          version
-          sha256_32bit
-          sha256_aarch64
-          openSha256
-          useGLVND
-          useProfiles
-          useFabricmanager
-          ibtSupport
-          prePatch
-          postPatch
-          patchFlags
-          patches
-          preInstall
-          postInstall
-          ;
-      };
-    in
-    callPackage ./binaries.nix (
-      driverArgs
-      // {
-        src = callPackage ./installer.nix installerArgs;
-        inherit libsOnly;
-        lib32 =
-          (pkgsi686Linux.callPackage ./binaries.nix (
-            driverArgs
-            // {
-              src = pkgsi686Linux.callPackage ./installer.nix installerArgs;
-              libsOnly = true;
-              lib32 = null;
-              firmware = false;
-            }
-          )).out;
-      }
-    );
-in
-nvidiaDriver.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    passthru = lib.recursiveUpdate prevAttrs.passthru {
-      mod =
-        if !libsOnly then
-          callPackage ./kernel-modules.nix {
-            open = false;
-            inherit fetchFromGithubOrNvidia;
-            inherit prePatch patches patchFlags;
-            version = finalAttrs.finalPackage.version;
-            src = finalAttrs.finalPackage.src;
-            broken = modulesBroken;
+    persistenced =
+      if usePersistenced then
+        lib.mapNullable (
+          hash:
+          callPackage ./persistenced.nix {
+            version = persistencedVersion;
+            inherit fetchFromGithubOrNvidia hash;
+            supportedPlatforms = nvidiaDriver.meta.platforms;
           }
-        else
-          { };
-      open = lib.mapNullable (
-        hash:
+        ) persistencedSha256
+      else
+        null;
+
+    fabricmanager =
+      if useFabricmanager then
+        lib.mapNullable (
+          hash:
+          callPackage ./fabricmanager.nix {
+            version = fabricmanagerVersion;
+            inherit hash;
+            supportedPlatforms = nvidiaDriver.meta.platforms;
+          }
+        ) fabricmanagerSha256
+      else
+        null;
+
+    modprobe = callPackage ./modprobe.nix {
+      hash = modprobeSha256;
+      inherit fetchFromGithubOrNvidia;
+      version = modprobeVersion;
+      supportedPlatforms = nvidiaDriver.meta.platforms;
+    };
+
+    inherit
+      settingsVersion
+      persistencedVersion
+      fabricmanagerVersion
+      modprobeVersion
+      ;
+
+  }
+  // lib.optionalAttrs (!i686bundled && !disable32Bit && sha256_32bit != null) {
+    # i686 archive older drivers take their 32-bit libraries from, kept on the
+    # branch for the hash verifier in `maintainers/scripts/`. Absent without such
+    # an archive or a host that builds i686, where it would be an evaluation error.
+    installer32 = pkgsi686Linux.callPackage ./installer.nix installerArgs;
+  }
+  // lib.optionalAttrs (kernel != null) {
+    # Kernel modules exist only in the `linuxPackages` instantiation, which
+    # passes `kernel`.
+    mod = callPackage ./kernel-modules.nix {
+      open = false;
+      inherit fetchFromGithubOrNvidia;
+      inherit prePatch patches patchFlags;
+      inherit
+        kernel
+        kernelModuleMakeFlags
+        version
+        branch
+        ;
+      src = self.installer;
+      # The installer archive exists only for the platforms the branch carries
+      # a hash for.
+      supportedPlatforms = [ "x86_64-linux" ] ++ lib.optional (sha256_aarch64 != null) "aarch64-linux";
+      # The kernel's stdenv, like every other out-of-tree module
+      inherit (kernel) stdenv;
+      broken = modulesBroken;
+    };
+
+    open =
+      if hasOpen then
         callPackage ./kernel-modules.nix {
           open = true;
-          inherit hash;
-          version = finalAttrs.finalPackage.version;
-          src = finalAttrs.finalPackage.src;
-          patchFlags = null;
-          prePatch = null;
+          # Fetched from source, so the default `supportedPlatforms` applies
+          src = openSrc;
+          hash = openSha256;
+          inherit
+            kernel
+            kernelModuleMakeFlags
+            version
+            branch
+            ;
           patches =
-            (map (rewritePatch {
-              from = "kernel";
-              to = "kernel-open";
-            }) patches)
+            lib.optionals (openSrc == null) (
+              map (rewritePatch {
+                from = "kernel";
+                to = "kernel-open";
+              }) patches
+            )
             ++ patchesOpen;
+          inherit (kernel) stdenv;
           broken = modulesBroken;
           inherit fetchFromGithubOrNvidia;
         }
-      ) openSha256;
-      settings =
-        if useSettings then
-          (if settings32Bit then pkgsi686Linux.callPackage else callPackage) ./settings.nix {
-            version = settingsVersion;
-            hash = settingsSha256;
-            withGtk2 = preferGtk2;
-            withGtk3 = !preferGtk2;
-            inherit fetchFromGithubOrNvidia useProfiles;
-            inherit (finalAttrs.meta) platforms;
-          }
-        else
-          { };
-      persistenced =
-        if usePersistenced then
-          lib.mapNullable (
-            hash:
-            callPackage ./persistenced.nix {
-              version = persistencedVersion;
-              inherit fetchFromGithubOrNvidia hash;
-              platforms = finalAttrs.finalPackage.meta.platforms;
-            }
-          ) persistencedSha256
-        else
-          { };
-      fabricmanager =
-        if useFabricmanager then
-          lib.mapNullable (
-            hash:
-            callPackage ./fabricmanager.nix {
-              version = fabricmanagerVersion;
-              inherit hash;
-              platforms = finalAttrs.finalPackage.meta.platforms;
-            }
-          ) fabricmanagerSha256
-        else
-          { };
-      modprobe = callPackage ./modprobe.nix {
-        inherit fetchFromGithubOrNvidia;
-        hash = modprobeSha256;
-        version = modprobeVersion;
-        nvidia_x11 = finalAttrs.finalPackage;
-      };
-      inherit
-        settingsVersion
-        persistencedVersion
-        fabricmanagerVersion
-        modprobeVersion
-        ;
-    };
+      else
+        null;
+
   }
+  # Old output and module-source spellings on the branch. The release and eval
+  # configs disable `allowAliases`, so the release walk never reaches a warning
+  # or a throw.
+  // lib.optionalAttrs config.allowAliases (
+    # `driverAliases` names exactly the members the driver has, so one it lacks
+    # stays absent and `? firmware`-style capability probes keep working.
+    lib.genAttrs driverAliases (
+      name:
+      lib.warnOnInstantiate "nvidiaPackages.${branch}.${name} is now .driver.${name}" nvidiaDriver.${name}
+    )
+    // {
+      modsrc = throw "nvidiaPackages.${branch}.modsrc has been removed. The kernel module is now built from the installer archive itself; see pkgs/os-specific/linux/nvidia-x11/README.md";
+    }
+  )
 )
diff --git a/pkgs/os-specific/linux/nvidia-x11/installer.nix b/pkgs/os-specific/linux/nvidia-x11/installer.nix
index b46f4dfe979b..3b99252a6b9f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/installer.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/installer.nix
@@ -16,7 +16,7 @@
   sha256_64bit,
   sha256_aarch64 ? null,
   acceptLicense ? config.nvidia.acceptLicense or false,
-  openSha256 ? null,
+  hasOpen ? false,
 }:
 
 let
@@ -45,7 +45,7 @@ let
   inherit (stdenvNoCC.hostPlatform) system;
 
   installer =
-    if !acceptLicense && openSha256 == null then
+    if !acceptLicense && !hasOpen then
       throwLicense
     else if system == "x86_64-linux" then
       fetchurl {
@@ -98,8 +98,6 @@ runCommand "nvidia-installer-source-${version}"
     ++ lib.optional (lib.versionOlder version "530") which
     ++ lib.optional (lib.versionAtLeast version "530") zstd;
 
-    passthru.is32Bit = system == "i686-linux";
-
     meta = {
       homepage = "https://www.nvidia.com/object/unix.html";
       description = "Unpacked NVIDIA driver installer, shared by the userspace and kernel module builds";
diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
index 997c42593985..58f4e75345b9 100644
--- a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
@@ -10,21 +10,33 @@
   version,
   src ? null,
   patches,
+  branch,
   patchFlags ? null,
   prePatch ? null,
   broken,
   hash ? null,
   kmod,
+  # Where the module can be built. The proprietary module comes from the
+  # installer archive, which only exists for platforms a branch has a hash for.
+  #
+  # A parameter named `platforms` would be filled by `callPackage` from
+  # `pkgs.platforms` (an attrset), while `meta.platforms` has to stay a list.
+  supportedPlatforms ? [
+    "x86_64-linux"
+    "aarch64-linux"
+  ],
 }:
 
-assert open -> hash != null;
+assert open -> src != null || hash != null;
 
 stdenv.mkDerivation {
   pname = "nvidia-${if open then "open" else "kernel-modules"}";
   version = "${version}-${kernel.version}";
 
   src =
-    if open then
+    if src != null then
+      src
+    else if open then
       fetchFromGithubOrNvidia {
         owner = "NVIDIA";
         repo = "open-gpu-kernel-modules";
@@ -36,8 +48,9 @@ stdenv.mkDerivation {
         postFetch = "rm -rf $out/.github $out/CHANGELOG.md";
       }
     else
-      src;
+      null;
 
+  passthru.branch = branch;
   driverVersion = version;
 
   inherit patches patchFlags prePatch;
@@ -106,10 +119,7 @@ stdenv.mkDerivation {
         ]
       else
         lib.licenses.unfreeRedistributable;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = supportedPlatforms;
     sourceProvenance =
       with lib.sourceTypes;
       [
diff --git a/pkgs/os-specific/linux/nvidia-x11/modprobe.nix b/pkgs/os-specific/linux/nvidia-x11/modprobe.nix
index f8f84dd75588..f4f23c3600f1 100644
--- a/pkgs/os-specific/linux/nvidia-x11/modprobe.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/modprobe.nix
@@ -4,7 +4,7 @@
   fetchFromGithubOrNvidia,
   fetchpatch,
   gnum4,
-  nvidia_x11,
+  supportedPlatforms,
   version,
   hash,
   versionCheckHook,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Load the NVIDIA kernel module and create NVIDIA character device files";
     homepage = "https://github.com/NVIDIA/nvidia-modprobe";
     license = lib.licenses.gpl2;
-    platforms = nvidia_x11.meta.platforms;
+    platforms = supportedPlatforms;
     maintainers = [ lib.maintainers.GaetanLepage ];
     teams = [ lib.teams.cuda ];
     mainProgram = "nvidia-modprobe";
diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 8603fb22f05d..118d1e398910 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -7,9 +7,9 @@
   pkg-config,
   addDriverRunpath,
   libtirpc,
-  platforms,
   version,
   hash,
+  supportedPlatforms,
   versionCheckHook,
 }:
 
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/nvidia-persistenced";
     description = "NVIDIA driver persistence daemon";
     license = lib.licenses.mit;
+    platforms = supportedPlatforms;
     maintainers = [ ];
     mainProgram = "nvidia-persistenced";
-    inherit platforms;
   };
 })
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index a1e56bcccc21..9d93f3f5b372 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -19,7 +19,7 @@
   libglvnd,
   wrapGAppsHook3,
   addDriverRunpath,
-  platforms,
+  supportedPlatforms,
   version,
   hash,
   useProfiles,
@@ -38,7 +38,7 @@ let
 
   meta = {
     homepage = "https://www.nvidia.com/object/unix.html";
-    inherit platforms;
+    platforms = supportedPlatforms;
   };
 
   libXNVCtrl = stdenv.mkDerivation {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dfe212b0d6e6..f066112dc3a9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2132,7 +2132,7 @@ mapAliases {
   numix-sx-gtk-theme = throw "'numix-sx-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   nushellFull = throw "'nushellFull' has been renamed to/replaced by 'nushell'"; # Converted to throw 2025-10-27
   nuXmv = warnAlias "'nuXmv' has been renamed to 'nuxmv'" nuxmv; # Added 2026-02-08
-  nvidia-modprobe = warnAlias "'nvidia-modprobe' has been moved to 'linuxPackages.nvidiaPackages.<driver>.modprobe'" self.linuxPackages.nvidiaPackages.latest.modprobe; # Added 2026-10-03
+  nvidia-modprobe = warnAlias "'nvidia-modprobe' has been moved to 'nvidiaPackages.<driver>.modprobe'" self.nvidiaPackages.latest.modprobe; # Added 2026-10-03
   nvtopPackages.amd = warnAlias "'nvtopPackages.amd' has been replaced by 'nvtop', which supports all GPU families" nvtop; # Added 2026-11-26
   nvtopPackages.apple = warnAlias "'nvtopPackages.apple' has been replaced by 'nvtop', which supports all GPU families" nvtop; # Added 2026-11-26
   nvtopPackages.enflame = warnAlias "'nvtopPackages.enflame' has been replaced by 'nvtop', which supports all GPU families" nvtop; # Added 2026-11-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81d525f61952..eafea8e2da77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5690,6 +5690,10 @@ with pkgs;
   nv-codec-headers-12 = nv-codec-headers.override { majorVersion = "12"; };
   nv-codec-headers-13 = nv-codec-headers.override { majorVersion = "13"; };
 
+  # The NVIDIA driver and userspace tools, one branch per driver version.
+  # `linuxPackages.nvidiaPackages` builds the same branches with kernel modules.
+  nvidiaPackages = recurseIntoAttrs (callPackage ../os-specific/linux/nvidia-x11 { });
+
   nvidiaCtkPackages = recurseIntoAttrs (
     callPackage ../by-name/nv/nvidia-container-toolkit/packages.nix { }
   );
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3582561c40f5..4fd6eef95d3e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -16,7 +16,7 @@
 # - Update packageAliases.linux_latest to the latest version
 
 let
-  inherit (lib) recurseIntoAttrs dontRecurseIntoAttrs;
+  inherit (lib) recurseIntoAttrs;
   inherit (linuxKernel)
     kernels
     kernelPatches
@@ -385,29 +385,21 @@ in
 
         nvidiabl = callPackage ../os-specific/linux/nvidiabl { };
 
-        nvidiaPackages = dontRecurseIntoAttrs (
-          lib.makeExtensible (_: callPackage ../os-specific/linux/nvidia-x11 { })
-        );
+        # The same factory as `pkgs.nvidiaPackages`, instantiated again with a
+        # kernel so each branch also provides its kernel modules. Only the kernel
+        # is passed; everything else comes from this scope, `stdenv` included.
+        # Not `recurseIntoAttrs`, so userspace is not duplicated as release jobs.
+        nvidiaPackages = callPackage ../os-specific/linux/nvidia-x11 {
+          inherit kernel kernelModuleMakeFlags;
+        };
 
-        nvidia_x11 = nvidiaPackages.stable;
-        nvidia_x11_beta = nvidiaPackages.beta;
-        nvidia_x11_latest = nvidiaPackages.latest;
-        nvidia_x11_legacy340 = nvidiaPackages.legacy_340;
-        nvidia_x11_legacy390 = nvidiaPackages.legacy_390;
-        nvidia_x11_legacy470 = nvidiaPackages.legacy_470;
-        nvidia_x11_legacy535 = nvidiaPackages.legacy_535;
-        nvidia_x11_legacy580 = nvidiaPackages.legacy_580;
-        nvidia_x11_production = nvidiaPackages.production;
-        nvidia_x11_vulkan_beta = nvidiaPackages.vulkan_beta;
-        nvidia_dc = nvidiaPackages.dc;
-
-        # this is not a replacement for nvidia_x11*
-        # only the opensource kernel driver exposed for hydra to build
-        nvidia_x11_beta_open = nvidiaPackages.beta.open;
-        nvidia_x11_latest_open = nvidiaPackages.latest.open;
-        nvidia_x11_production_open = nvidiaPackages.production.open;
-        nvidia_x11_stable_open = nvidiaPackages.stable.open;
-        nvidia_x11_vulkan_beta_open = nvidiaPackages.vulkan_beta.open;
+        # Release-walk path for the per-kernel modules; nothing else should use
+        # it, since the branches are the interface.
+        nvidiaModules = recurseIntoAttrs (
+          lib.genAttrs nvidiaPackages.branches (
+            branch: lib.recurseIntoAttrs { inherit (nvidiaPackages.${branch}) mod open; }
+          )
+        );
 
         nxp-pn5xx = callPackage ../os-specific/linux/nxp-pn5xx { };
 
@@ -623,6 +615,64 @@ in
         nvidia_dc_535 = throw "nvidiaPackages.dc_535 removed, soon reaches end of life, see https://endoflife.date/nvidia"; # added 2026-03-08
         fwts-efi-runtime = throw "fwts-efi-runtime has been replaced by efi_test starting with kernel version 4.8, see https://bugs.launchpad.net/fwts/+bug/2138473"; # added 2026-05-16
       }
+      // lib.optionalAttrs config.allowAliases (
+        # Old names for the driver and its kernel modules, kept for one release.
+        # They name the `nvidiaPackages` member, so the tools and modules stay
+        # reachable while the warning names the replacement.
+        lib.mapAttrs
+          (
+            old: branch:
+            let
+              pkg = nvidiaPackages.${branch};
+            in
+            lib.warnOnInstantiate
+              "linuxPackages.${old} has been moved to linuxPackages.nvidiaPackages.${branch}. The driver is .driver; the tools are .settings, .persistenced, .fabricmanager and .modprobe; the kernel modules are .mod and .open"
+              (
+                pkg.driver.overrideAttrs (prev: {
+                  passthru = (prev.passthru or { }) // {
+                    inherit (pkg)
+                      settings
+                      persistenced
+                      fabricmanager
+                      modprobe
+                      mod
+                      open
+                      ;
+                    modsrc = throw "linuxPackages.${old}.modsrc has been removed; the kernel module is built from the installer archive, see pkgs/os-specific/linux/nvidia-x11/README.md";
+                  };
+                })
+              )
+          )
+          {
+            nvidia_x11 = "stable";
+            nvidia_x11_beta = "beta";
+            nvidia_x11_latest = "latest";
+            nvidia_x11_legacy340 = "legacy_340";
+            nvidia_x11_legacy390 = "legacy_390";
+            nvidia_x11_legacy470 = "legacy_470";
+            nvidia_x11_legacy535 = "legacy_535";
+            nvidia_x11_legacy580 = "legacy_580";
+            nvidia_x11_production = "production";
+            nvidia_x11_vulkan_beta = "vulkan_beta";
+            nvidia_dc = "dc";
+          }
+        //
+          lib.mapAttrs
+            (
+              old: branch:
+              lib.mapNullable (
+                open:
+                lib.warnOnInstantiate "linuxPackages.${old} has been moved to linuxPackages.nvidiaPackages.${branch}.open" open
+              ) nvidiaPackages.${branch}.open
+            )
+            {
+              nvidia_x11_beta_open = "beta";
+              nvidia_x11_latest_open = "latest";
+              nvidia_x11_production_open = "production";
+              nvidia_x11_stable_open = "stable";
+              nvidia_x11_vulkan_beta_open = "vulkan_beta";
+            }
+      )
     )).extend
       (lib.fixedPoints.composeManyExtensions kernelPackagesExtensions);
 
