From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/fastrpc: support per-domain DSP architecture fallbacks
Date: Sun, 29 Nov 2026 21:15:41 +0000
Message-ID: <595228.patch.9464774f614a@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228/commits/9464774f614a4524bcf3d782e2fca2c2bd2f2f61
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
---
 nixos/modules/services/hardware/fastrpc.md  |  4 +++
 nixos/modules/services/hardware/fastrpc.nix | 30 +++++++++++++++++----
 nixos/tests/fastrpc.nix                     | 29 +++++++++++++++++---
 3 files changed, 55 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/hardware/fastrpc.md b/nixos/modules/services/hardware/fastrpc.md
index 148cd0e542d1..24f407af48ec 100644
--- a/nixos/modules/services/hardware/fastrpc.md
+++ b/nixos/modules/services/hardware/fastrpc.md
@@ -21,6 +21,10 @@ The example uses the model from the device tree selected by {option}`hardware.de
 If the bootloader selects the device tree, set {option}`services.fastrpc.machineName` to the exact model from `/proc/device-tree/model`.
 Use {option}`services.fastrpc.extraDspPackages` to add application libraries to individual domains.
 
+If the kernel cannot report a DSP's architecture, set a fallback for that domain.
+For example, set `services.fastrpc.dspArch.cdsp = "v81";` for the compute DSP on Glymur.
+The same option is available for `adsp`, `mdsp` and `sdsp`.
+
 Dynamic user process domains work without a system listener.
 For boards that require a compute DSP listener, set `services.fastrpc.rootDaemons = [ "cdsp" ];`.
 The listener starts when the corresponding device appears.
diff --git a/nixos/modules/services/hardware/fastrpc.nix b/nixos/modules/services/hardware/fastrpc.nix
index 46d25dd63133..18ef49389580 100644
--- a/nixos/modules/services/hardware/fastrpc.nix
+++ b/nixos/modules/services/hardware/fastrpc.nix
@@ -41,11 +41,16 @@ let
     fi
   '';
 
-  yamlFor = model: ''
-    machines:
-      ${model}:
-        DSP_LIBRARY_PATH: fastrpc/dsp
-  '';
+  yamlFor =
+    model:
+    ''
+      machines:
+        ${model}:
+          DSP_LIBRARY_PATH: fastrpc/dsp
+    ''
+    + lib.concatMapAttrsStringSep "" (
+      domain: arch: lib.optionalString (arch != null) "    ${lib.toUpper domain}_ARCH: ${arch}\n"
+    ) cfg.dspArch;
 
   configurationFile =
     if cfg.machineName != null then
@@ -145,6 +150,21 @@ in
       '';
     };
 
+    dspArch = lib.genAttrs [ "adsp" "cdsp" "mdsp" "sdsp" ] (
+      domain:
+      lib.mkOption {
+        # FastRPC stores the prefix, hex digits and terminating NUL in eight bytes.
+        type = lib.types.nullOr (lib.types.strMatching "v[0-9a-f]{1,6}");
+        default = null;
+        example = if domain == "cdsp" then "v81" else "v60";
+        description = ''
+          Fallback Hexagon architecture for ${lib.toUpper domain} when the kernel
+          cannot report `ARCH_VER`. Leave unset to omit `${lib.toUpper domain}_ARCH`
+          from the machine configuration.
+        '';
+      }
+    );
+
     rootDaemons = lib.mkOption {
       type = lib.types.listOf (lib.types.enum (lib.attrNames rootDaemonUnits));
       default = [ ];
diff --git a/nixos/tests/fastrpc.nix b/nixos/tests/fastrpc.nix
index a824aa2f396e..d2b7582b5a9f 100644
--- a/nixos/tests/fastrpc.nix
+++ b/nixos/tests/fastrpc.nix
@@ -27,6 +27,12 @@ let
       };
     }).config;
   defaults = configure { services.fastrpc.machineName = model; };
+  computeOnly = configure {
+    services.fastrpc = {
+      machineName = model;
+      dspArch.cdsp = "v81";
+    };
+  };
   selected = configure {
     hardware.deviceTree = {
       enable = true;
@@ -40,6 +46,12 @@ let
       '';
     };
     services.fastrpc = {
+      dspArch = {
+        adsp = "v68";
+        cdsp = "v81";
+        mdsp = "v60";
+        sdsp = "v6a";
+      };
       extraDspPackages.cdsp = [ application ];
       rootDaemons = [ "cdsp" ];
       audioPd.enable = true;
@@ -57,9 +69,20 @@ runCommand "fastrpc-nixos-test"
   }
   ''
     test -f ${defaults.environment.etc."qcom/fastrpc/dsp".source}/cdsp/shell
-    cmp ${(yaml defaults).source} ${(yaml selected).source}
-    grep -F '${builtins.toJSON model}:' ${(yaml selected).source}
-    grep -F 'DSP_LIBRARY_PATH: fastrpc/dsp' ${(yaml selected).source}
+    cat > expected.yaml <<'EOF'
+    machines:
+      ${builtins.toJSON model}:
+        DSP_LIBRARY_PATH: fastrpc/dsp
+    EOF
+    cmp expected.yaml ${(yaml defaults).source}
+    { cat expected.yaml; echo '    CDSP_ARCH: v81'; } | cmp - ${(yaml computeOnly).source}
+    cat >> expected.yaml <<'EOF'
+        ADSP_ARCH: v68
+        CDSP_ARCH: v81
+        MDSP_ARCH: v60
+        SDSP_ARCH: v6a
+    EOF
+    cmp expected.yaml ${(yaml selected).source}
 
     dsp=${etc."qcom/fastrpc/dsp".source}
     test "$(cat "$dsp/cdsp/shell")" = board
