From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/device-tree: add automatic UEFI selection
Date: Mon, 28 Dec 2026 09:19:13 +0000
Message-ID: <608396.patch.d65915caa92c@nixpkgs.nixlore.dev>
In-Reply-To: <608396@nixpkgs.nixlore.dev>
References: <608396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608396/commits/d65915caa92c2fb38be51afd1e922bf5b73fae94
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Embed candidate DTBs and hardware IDs in UKIs, use automatic selection for systemd-boot entries, and enable it on the AArch64 installation CD.

Assisted-By: kimi-k3.1-pro
Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 nixos/modules/hardware/device-tree.nix        | 130 +++++++++++++++---
 .../installer/cd-dvd/installation-cd-base.nix |   1 +
 nixos/modules/installer/cd-dvd/iso-image.nix  |  38 +++--
 .../systemd-boot/systemd-boot-builder.py      |   8 +-
 .../boot/loader/systemd-boot/systemd-boot.nix |   4 +
 nixos/modules/system/boot/uki.nix             |  65 +++++++--
 6 files changed, 208 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 3ba99cefcb20..ed0e7385c7b1 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -81,6 +81,20 @@ let
 
   filteredDTBs = filterDTBs cfg.dtbSource;
 
+  autoEnabled = cfg.enable && cfg.autoSelect.enable && cfg.name == null;
+
+  selectedDTBPaths =
+    if cfg.autoSelect.dtbs != null then
+      pkgs.writeText "device-tree-auto-paths" (lib.concatMapStrings (dtb: "${dtb}\n") cfg.autoSelect.dtbs)
+    else if cfg.enable && cfg.package != null && cfg.autoSelect.hwidDatabase != null then
+      pkgs.runCommand "device-tree-auto-paths" { } ''
+        ${pkgs.buildPackages.stubble}/share/stubble/finddtbs.py ${cfg.package} ${cfg.autoSelect.hwidDatabase} \
+          | LC_ALL=C sort -u > $out
+        test -s $out
+      ''
+    else
+      pkgs.emptyFile;
+
   # Fill in `dtboFile` for each overlay if not set already.
   # Existence of one of these is guarded by assertion below
   withDTBOs =
@@ -186,6 +200,55 @@ in
         '';
       };
 
+      autoSelect = {
+        enable = lib.mkEnableOption ''
+          automatic device tree selection during UEFI boot.
+
+          This embeds candidate DTBs and hardware IDs in an EFI kernel image.
+          The EFI stub selects a candidate using the firmware device tree's
+          compatible string or SMBIOS hardware IDs before starting the kernel.
+          An explicit {option}`hardware.deviceTree.name` takes precedence over
+          automatic selection. If no candidate matches, the firmware-provided
+          hardware description remains in use.
+
+          Each additional candidate increases the size of the full
+          `system.build.uki` and the compatibility
+          `system.build.deviceTreeAutoKernel`. The latter is used by GRUB and
+          `systemd-boot` Type #1 entries and retains their external initrd and
+          kernel command line. Sign the final image within Nix so the DTBs and
+          mapping data are covered by its signature and TPM measurements.
+        '';
+
+        hwidDatabase = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = "${pkgs.buildPackages.stubble}/share/stubble/hwids";
+          defaultText = lib.literalExpression ''"''${pkgs.buildPackages.stubble}/share/stubble/hwids"'';
+          example = lib.literalExpression "./hwids";
+          description = ''
+            Directory containing ukify-compatible hardware ID JSON files.
+            Set to `null` to disable SMBIOS hardware ID matching and use only
+            firmware device tree compatible matching. Automatic DTB discovery
+            requires a database.
+          '';
+        };
+
+        dtbs = lib.mkOption {
+          type = lib.types.nullOr (lib.types.listOf lib.types.path);
+          default = null;
+          example = lib.literalExpression ''
+            [
+              "''${config.boot.kernelPackages.kernel}/dtbs/qcom/x1e78100-lenovo-thinkpad-t14s.dtb"
+            ]
+          '';
+          description = ''
+            Explicit DTB candidates to embed for automatic selection. When
+            `null`, candidates are discovered from
+            {option}`hardware.deviceTree.package` using `hwidDatabase`.
+            Explicit candidates preserve their order and bypass discovery.
+          '';
+        };
+      };
+
       filter = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
@@ -229,25 +292,54 @@ in
     };
   };
 
-  config = lib.mkIf (cfg.enable) {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      assertions =
+        let
+          invalidOverlay = o: (o.dtsFile == null) && (o.dtsText == null) && (o.dtboFile == null);
+        in
+        lib.singleton {
+          assertion = lib.all (o: !invalidOverlay o) cfg.overlays;
+          message = ''
+            deviceTree overlay needs one of dtsFile, dtsText or dtboFile set.
+            Offending overlay(s):
+            ${toString (map (o: o.name) (builtins.filter invalidOverlay cfg.overlays))}
+          '';
+        };
 
-    assertions =
-      let
-        invalidOverlay = o: (o.dtsFile == null) && (o.dtsText == null) && (o.dtboFile == null);
-      in
-      lib.singleton {
-        assertion = lib.all (o: !invalidOverlay o) cfg.overlays;
-        message = ''
-          deviceTree overlay needs one of dtsFile, dtsText or dtboFile set.
-          Offending overlay(s):
-          ${toString (map (o: o.name) (builtins.filter invalidOverlay cfg.overlays))}
-        '';
-      };
+      hardware.deviceTree.package =
+        if (cfg.overlays != [ ]) then
+          pkgs.deviceTree.applyOverlays filteredDTBs (withDTBOs cfg.overlays)
+        else
+          filteredDTBs;
+    })
 
-    hardware.deviceTree.package =
-      if (cfg.overlays != [ ]) then
-        pkgs.deviceTree.applyOverlays filteredDTBs (withDTBOs cfg.overlays)
-      else
-        filteredDTBs;
-  };
+    (lib.mkIf (cfg.autoSelect.enable && cfg.name == null) {
+      assertions = [
+        {
+          assertion = cfg.enable && cfg.package != null;
+          message = "hardware.deviceTree.autoSelect requires hardware.deviceTree.enable and a DTB package";
+        }
+        {
+          assertion = cfg.autoSelect.hwidDatabase != null || cfg.autoSelect.dtbs != null;
+          message = "hardware.deviceTree.autoSelect requires hwidDatabase for DTB discovery or an explicit dtbs list";
+        }
+        {
+          assertion = cfg.autoSelect.dtbs == null || cfg.autoSelect.dtbs != [ ];
+          message = "hardware.deviceTree.autoSelect.dtbs must contain at least one candidate when set";
+        }
+        {
+          assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
+          message = "hardware.deviceTree.autoSelect requires a kernel with EFI boot stub support";
+        }
+      ];
+    })
+
+    (lib.mkIf autoEnabled {
+      system.build.deviceTreeAuto = {
+        inherit selectedDTBPaths;
+        inherit (cfg.autoSelect) hwidDatabase;
+      };
+    })
+  ];
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
index 48aabadb16a8..4e8fc117a1ce 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
@@ -17,6 +17,7 @@
   ];
 
   hardware.enableAllHardware = true;
+  hardware.deviceTree.autoSelect.enable = lib.mkDefault pkgs.stdenv.hostPlatform.isAarch64;
 
   # Adds terminus_font for people with HiDPI displays
   console.packages = options.console.packages.default ++ [ pkgs.terminus_font ];
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ff3277de9409..efadc3b7af2d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -9,6 +9,18 @@
   ...
 }:
 let
+  rawBootKernel = cfg: cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
+
+  bootKernel =
+    cfg:
+    let
+      dtAuto = cfg.hardware.deviceTree;
+    in
+    if dtAuto.enable && dtAuto.autoSelect.enable && dtAuto.name == null then
+      cfg.system.build.deviceTreeAutoKernel + "/" + cfg.system.boot.loader.kernelFile
+    else
+      rawBootKernel cfg;
+
   # Builds a single menu entry
   menuBuilderGrub2 =
     {
@@ -45,7 +57,7 @@ let
           (lib.optionalString (cfg.isoImage.configurationName != null) (" " + cfg.isoImage.configurationName))
         ];
         params = "init=${cfg.system.build.toplevel}/init ${toString cfg.boot.kernelParams} ${toString params}";
-        image = "/boot/${cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile}";
+        image = "/boot/${bootKernel cfg}";
         initrd = "/boot/${cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile}";
         class = "installer";
       };
@@ -913,16 +925,22 @@ in
       let
         cfgFiles =
           cfg:
-          lib.optionals cfg.isoImage.showConfiguration [
-            {
-              source = cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
-              target = "/boot/" + cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
-            }
-            {
-              source = cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
-              target = "/boot/" + cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
+          lib.optionals cfg.isoImage.showConfiguration (
+            [
+              {
+                source = bootKernel cfg;
+                target = "/boot/" + bootKernel cfg;
+              }
+              {
+                source = cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
+                target = "/boot/" + cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
+              }
+            ]
+            ++ lib.optional (cfg.isoImage.makeBiosBootable && bootKernel cfg != rawBootKernel cfg) {
+              source = rawBootKernel cfg;
+              target = "/boot/" + rawBootKernel cfg;
             }
-          ]
+          )
           ++ lib.concatLists (
             lib.mapAttrsToList (_: { configuration, ... }: cfgFiles configuration) cfg.specialisation
           );
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8b6fb5414265..7ba21e42397d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -54,6 +54,7 @@ class BootSpec:
     specialisations: dict[str, "BootSpec"]
     sortKey: str  # noqa: N815
     devicetree: Path | None = None  # noqa: N815
+    efiKernel: Path | None = None  # noqa: N815
     initrdSecrets: str | None = None  # noqa: N815
 
 
@@ -350,6 +351,7 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
     systemdBootExtension = bootspec_json.get("org.nixos.systemd-boot", {})
     sortKey = systemdBootExtension.get("sortKey", "nixos")
     devicetree = systemdBootExtension.get("devicetree")
+    efiKernel = systemdBootExtension.get("efiKernel")
 
     extraInitrdExtension = bootspec_json.get("org.nixos.extra-initrd.v1", {})
     extraInitrdPaths = list(
@@ -358,6 +360,8 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
 
     if devicetree:
         devicetree = Path(devicetree)
+    if efiKernel:
+        efiKernel = Path(efiKernel)
 
     main_json = bootspec_json["org.nixos.bootspec.v1"]
     for attr in ("kernel", "initrd", "toplevel"):
@@ -368,6 +372,7 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
         specialisations=specialisations,
         sortKey=sortKey,
         devicetree=devicetree,
+        efiKernel=efiKernel,
         extraInitrdPaths=extraInitrdPaths,
     )
 
@@ -391,7 +396,8 @@ def boot_file(
 ) -> tuple[BootFileList, str]:
     if specialisation:
         bootspec = bootspec.specialisations[specialisation]
-    kernel = BootFile.from_source(bootspec.kernel)
+    kernel_source = bootspec.efiKernel if bootspec.efiKernel is not None else bootspec.kernel
+    kernel = BootFile.from_source(kernel_source)
     initrd = BootFile.from_initrd(
         generation,
         bootspec.initrd,
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..fca93dff19e7 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -12,6 +12,9 @@ let
 
   efi = config.boot.loader.efi;
 
+  dtAuto = config.hardware.deviceTree;
+  dtAutoEnabled = dtAuto.enable && dtAuto.autoSelect.enable && dtAuto.name == null;
+
   # We check the source code in a derivation that does not depend on the
   # system configuration so that most users don't have to redo the check and require
   # the necessary dependencies.
@@ -647,6 +650,7 @@ in
     boot.bootspec.extensions."org.nixos.systemd-boot" = {
       inherit (config.boot.loader.systemd-boot) sortKey;
       devicetree = lib.mkIf cfg.installDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
+      efiKernel = lib.mkIf dtAutoEnabled "${config.system.build.deviceTreeAutoKernel}/${config.system.boot.loader.kernelFile}";
     };
 
     system = {
diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
index 79f7a909dc36..144b712e880d 100644
--- a/nixos/modules/system/boot/uki.nix
+++ b/nixos/modules/system/boot/uki.nix
@@ -13,7 +13,25 @@ let
 
   format = pkgs.formats.ini { };
 
-  ukiSettings = lib.filterAttrsRecursive (_: v: v != null) cfg.settings;
+  dtAuto = config.hardware.deviceTree;
+  dtAutoEnabled = dtAuto.enable && dtAuto.autoSelect.enable && dtAuto.name == null;
+
+  ukiSettings = lib.filterAttrsRecursive (_: v: v != null) (
+    lib.recursiveUpdate cfg.settings (
+      lib.optionalAttrs dtAutoEnabled {
+        UKI = {
+          DeviceTreeAuto = "@deviceTreeAuto@";
+          HWIDs = config.system.build.deviceTreeAuto.hwidDatabase;
+        };
+      }
+    )
+  );
+
+  baseConfigFile = format.generate "ukify.conf" ukiSettings;
+  autoConfigFile = pkgs.runCommand "ukify-auto.conf" { } ''
+    substitute ${baseConfigFile} $out --subst-var-by deviceTreeAuto \
+      "$(paste -sd ' ' ${config.system.build.deviceTreeAuto.selectedDTBPaths})"
+  '';
 in
 
 {
@@ -96,7 +114,9 @@ in
           };
     };
 
-    boot.uki.configFile = lib.mkOptionDefault (format.generate "ukify.conf" ukiSettings);
+    boot.uki.configFile = lib.mkOptionDefault (
+      if dtAutoEnabled then autoConfigFile else baseConfigFile
+    );
 
     system.boot.loader.ukiFile =
       let
@@ -107,12 +127,41 @@ in
       in
       name + versionInfix + triesInfix + ".efi";
 
-    system.build.uki = pkgs.runCommand config.system.boot.loader.ukiFile { } ''
-      mkdir -p $out
-      ${pkgs.buildPackages.systemdUkify}/lib/systemd/ukify build \
-        --config=${cfg.configFile} \
-        --output="$out/${config.system.boot.loader.ukiFile}"
-    '';
+    system.build = {
+      uki = pkgs.runCommand config.system.boot.loader.ukiFile { } ''
+        mkdir -p $out
+        ${pkgs.buildPackages.systemdUkify}/lib/systemd/ukify build \
+          --config=${cfg.configFile} \
+          --output="$out/${config.system.boot.loader.ukiFile}"
+      '';
+    }
+    // lib.optionalAttrs dtAutoEnabled {
+      deviceTreeAutoKernel = pkgs.runCommand "device-tree-auto-kernel" { } ''
+        mkdir -p $out
+        args=(
+          build
+          --linux=${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}
+          --stub=${config.systemd.package}/lib/systemd/boot/efi/linux${efiArch}.efi.stub
+          --efi-arch=${efiArch}
+          --os-release=
+          --output=$out/${config.system.boot.loader.kernelFile}
+        )
+        while IFS= read -r dtb; do
+          args+=(--devicetree-auto="$dtb")
+        done < ${config.system.build.deviceTreeAuto.selectedDTBPaths}
+        ${
+          if config.system.build.deviceTreeAuto.hwidDatabase != null then
+            ''
+              args+=(--hwids=${config.system.build.deviceTreeAuto.hwidDatabase})
+            ''
+          else
+            ''
+              args+=(--hwids=)
+            ''
+        }
+        ${pkgs.buildPackages.systemdUkify}/lib/systemd/ukify "''${args[@]}"
+      '';
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ nikstur ];
