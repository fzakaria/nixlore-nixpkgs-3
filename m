From: "nulvox" <38874956+nulvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.msi-ec: 0-unstable-2026-08-02 -> 0-unstable-2026-12-15
Date: Thu, 31 Dec 2026 07:32:03 +0000
Message-ID: <609733.patch.42f2755978cb@nixpkgs.nixlore.dev>
In-Reply-To: <609733@nixpkgs.nixlore.dev>
References: <609733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609733/commits/42f2755978cb814393403f1e08d29b10981a8007
X-GitHub-Login: nulvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231073203.GOo-ig1aiIPrihDGklIruZWUjYylWNQ3UDSPwIjiUJE@z>

Assisted-by: ChatGPT Codex (OpenAI; GPT-6.2-Astra)
Changelog: https://github.com/MControlSuite/msi-ec/compare/050d4394a6747ebd106ae2f8ddb3a4eebe7c700f...92102fc149707bc918cd9935eb80aca65c8310d6
---
 pkgs/os-specific/linux/msi-ec/default.nix     | 11 +++---
 .../patches/kernel-string-choices.patch       | 37 -------------------
 2 files changed, 5 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch

diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
index a2f7b226389b..90578a18e3ab 100644
--- a/pkgs/os-specific/linux/msi-ec/default.nix
+++ b/pkgs/os-specific/linux/msi-ec/default.nix
@@ -9,20 +9,19 @@
 }:
 stdenv.mkDerivation {
   pname = "msi-ec-kmods";
-  version = "0-unstable-2026-08-02";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
-    owner = "BeardOverflow";
+    owner = "MControlSuite";
     repo = "msi-ec";
-    rev = "050d4394a6747ebd106ae2f8ddb3a4eebe7c700f";
-    hash = "sha256-b7wwZstjeLPEsxIjmZentDwkQTxdBYbpJfdOR24Ofww=";
+    rev = "92102fc149707bc918cd9935eb80aca65c8310d6";
+    hash = "sha256-RpuO0pPLUc1cpP58PSEP1wOl8+b9QJG5mRIxOloUxzE=";
   };
 
   dontMakeSourcesWritable = false;
 
   patches = [
     ./patches/makefile.patch
-    ./patches/kernel-string-choices.patch
   ];
 
   hardeningDisable = [ "pic" ];
@@ -40,7 +39,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Kernel modules for MSI Embedded controller";
-    homepage = "https://github.com/BeardOverflow/msi-ec";
+    homepage = "https://github.com/MControlSuite/msi-ec";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.m1dugh ];
     platforms = [
diff --git a/pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch b/pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch
deleted file mode 100644
index da55ad77bdef..000000000000
--- a/pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch
+++ /dev/null
@@ -1,37 +0,0 @@
---- a/msi-ec.c
-+++ b/msi-ec.c
-@@ -38,7 +38,12 @@
- #include <linux/slab.h>
- #include <linux/version.h>
- #include <linux/rtc.h>
--#include <linux/string_choices.h>
-+
-+#include <linux/version.h>
-+#if LINUX_VERSION_CODE >= KERNEL_VERSION(6,6,0)
-+#include <linux/string_choices.h>
-+#endif
-+
-
- static DEFINE_MUTEX(ec_set_by_mask_mutex);
- static DEFINE_MUTEX(ec_unset_by_mask_mutex);
-@@ -1141,6 +1146,20 @@ static struct msi_ec_conf CONF52 __initdata = {
- 	},
- };
-
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(6,1,0)
-+/* Define our own string choice helpers for older kernels */
-+static inline const char *str_on_off(bool v)
-+{
-+    return v ? "on" : "off";
-+}
-+
-+static inline const char *str_yes_no(bool v)
-+{
-+    return v ? "yes" : "no";
-+}
-+#endif
-+
-+
- static struct msi_ec_conf *CONFIGURATIONS[] __initdata = {
- 	&CONF0,
- 	&CONF1,
