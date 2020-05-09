From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kernel/autoModuleSignHook: init
Date: Sat, 09 May 2020 20:26:13 +0000
Message-ID: <87426.patch.ed6e166d027e@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426/commits/ed6e166d027e63d98d4bf73907bfca906f721d1f
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/sign-module.sh | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix              |  7 +++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/sign-module.sh

diff --git a/pkgs/os-specific/linux/kernel/sign-module.sh b/pkgs/os-specific/linux/kernel/sign-module.sh
new file mode 100644
index 000000000000..52ba0b5b1396
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/sign-module.sh
@@ -0,0 +1,14 @@
+preInstallPhases+=" moduleSignPhase"
+
+moduleSignPhase() {
+    runHook preModuleSign
+
+    if [ ! -z "@hash@" ] && [ -f "@kernel@/certs/signing_key.pem" ] && [ -f "@kernel@/certs/signing_key.x509" ]; then
+      for mod in `find -name '*.ko'`; do
+        echo "signing '$mod'"
+        @kernel@/scripts/sign-file @hash@ @kernel@/certs/signing_key.pem @kernel@/certs/signing_key.x509 "$mod"
+      done
+    fi
+
+    runHook postModuleSign
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b080f3d3b819..6d5c7ce702a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18840,6 +18840,13 @@ in
     inherit (kernel) isXen isZen isHardened isLibre;
     inherit (kernel) kernelOlder kernelAtLeast;
 
+    autoModuleSignHook = makeSetupHook
+      { substitutions =
+        { kernel = kernel.dev + "/lib/modules/${kernel.modDirVersion}/build";
+          hash = if (kernel.configfile.structuredConfig ? MODULE_SIG_HASH)
+            then kernel.configfile.structuredConfig.MODULE_SIG_HASH.freeform else ""; }; }
+      ../os-specific/linux/kernel/sign-module.sh;
+
     # Obsolete aliases (these packages do not depend on the kernel).
     inherit (pkgs) odp-dpdk pktgen; # added 2018-05
 
