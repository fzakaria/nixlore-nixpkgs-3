From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr-openxc7: init at 1.0.0
Date: Mon, 14 Dec 2026 19:32:17 +0000
Message-ID: <602435.patch.d25c48ad8ba4@nixpkgs.nixlore.dev>
In-Reply-To: <602435@nixpkgs.nixlore.dev>
References: <602435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602435/commits/d25c48ad8ba4077f94c3db71b6e74d7e9c0791e9
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextpnr-openxc7/package.nix | 130 ++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ne/nextpnr-openxc7/package.nix

diff --git a/pkgs/by-name/ne/nextpnr-openxc7/package.nix b/pkgs/by-name/ne/nextpnr-openxc7/package.nix
new file mode 100644
index 000000000000..1b19741edb06
--- /dev/null
+++ b/pkgs/by-name/ne/nextpnr-openxc7/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  fetchFromGitHub,
+  nextpnr,
+
+  enableGui ? false,
+
+  architectures ? [
+    "ice40"
+    "ecp5"
+    "nexus"
+    "generic"
+
+    # The following uarchitectures are under the himbaechel architecture
+    "gowin"
+    "ng-ultra"
+    "gatemate"
+    "example"
+    "xilinx"
+  ],
+
+  # Which xilinx devices to build for, null to build all.
+  xilinx-devices ? null,
+}:
+let
+  prjxray-db = fetchFromGitHub {
+    owner = "openxc7";
+    repo = "prjxray-db";
+    rev = "8a0a5e656e49d292fd845bceab11401158aa2559";
+    hash = "sha256-cqWi34lE5z0hfEib9YrQg8bTgupli43Su80Pkh56s4g=";
+  };
+
+  uArches = [
+    "gowin"
+    "ng-ultra"
+    "gatemate"
+    "example"
+    "xilinx"
+  ];
+  selectedUArches = lib.intersectLists uArches architectures;
+
+  majorArches = [
+    "ice40"
+    "ecp5"
+    "nexus"
+    "generic"
+    "himbaechel"
+  ];
+  selectedArches = lib.intersectLists majorArches (
+    architectures ++ lib.optional (selectedUArches != [ ]) "himbaechel"
+  );
+
+  selectedXilinxDevices =
+    if (lib.elem "xilinx" selectedUArches) then
+      if xilinx-devices != null then
+        xilinx-devices
+        ++ [
+          # This devices are required for tests, so just build them always
+          "xc7a50t"
+          "xc7k325t"
+        ]
+      else
+        xilinx-devices
+    else
+      null;
+
+  hasArch = arch: output: lib.optionals (lib.elem arch selectedArches) output;
+  hasUArch = arch: output: lib.optionals (lib.elem arch selectedUArches) output;
+in
+(nextpnr.override {
+  inherit enableGui;
+  architectures = selectedArches ++ (lib.lists.remove "xilinx" selectedUArches);
+}).overrideAttrs
+  (
+    finalAttrs: oldAttrs: {
+      pname = "nextpnr-openxc7";
+      version = "1.0.0";
+
+      src = fetchFromGitHub {
+        owner = "openxc7";
+        repo = "nextpnr";
+        tag = finalAttrs.version;
+        hash = "sha256-jcxkUkJ7jer7ydXZaqllvkcihqPvaJNXf1pPhChfs0g=";
+        fetchSubmodules = true;
+        leaveDotGit = true;
+        postFetch = "rm -rf $out/.git";
+      };
+
+      checkValidArch =
+        if selectedArches == [ ] then
+          lib.throw ''
+            No valid architecture selected! Please enable at least one of the following
+              [ ice40 ecp5 nexus generic gowin ng-ultra gatemate example xilinx ]
+          ''
+        else
+          "";
+
+      cmakeFlags =
+        oldAttrs.cmakeFlags
+        ++ [
+          (lib.cmakeFeature "ARCH" (lib.strings.concatStringsSep ";" selectedArches))
+        ]
+        ++ hasArch "himbaechel" [
+          (lib.cmakeFeature "HIMBAECHEL_UARCH" (lib.strings.concatStringsSep ";" selectedUArches))
+        ]
+        ++ hasUArch "xilinx" [
+          (lib.cmakeFeature "HIMBAECHEL_PRJXRAY_DB" prjxray-db.outPath)
+        ]
+        ++ (lib.optional (selectedXilinxDevices != null) (
+          lib.cmakeFeature "HIMBAECHEL_XILINX_DEVICES" (
+            lib.strings.concatStringsSep ";" selectedXilinxDevices
+          )
+        ));
+
+      passthru = {
+        inherit prjxray-db;
+      };
+
+      requiredSystemFeatures = [ "big-parallel" ];
+
+      meta = nextpnr.meta // {
+        description = "Place and route tool for FPGAs, with patches for Xilinx from openXC7";
+        homepage = "https://github.com/openXC7/nextpnr";
+        maintainers = with lib.maintainers; [
+          kloenk
+          rcoeurjoly
+        ];
+      };
+    }
+  )
