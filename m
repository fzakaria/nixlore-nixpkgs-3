From: "kaayzouee" <193052566+kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidra-firmware-utils: fix build with Ghidra 12.2
Date: Fri, 01 Jan 2027 14:41:07 +0000
Message-ID: <610173.patch.df35f8a4a648@nixpkgs.nixlore.dev>
In-Reply-To: <610173@nixpkgs.nixlore.dev>
References: <610173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610173/commits/df35f8a4a648135081cefea23b4f53dc79221192
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra-firmware-utils/default.nix         |  2 ++
 .../ghidra-firmware-utils/ghidra-12.2.patch   | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/ghidra-12.2.patch

diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
index b60e82a5a987..3bf624c69542 100644
--- a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
@@ -14,6 +14,8 @@ buildGhidraExtension (finalAttrs: {
     hash = "sha256-M2GC2LHitZ9kJ5lOMb8koi4sxXGwXn119KXNb9BYArA=";
   };
 
+  patches = [ ./ghidra-12.2.patch ];
+
   meta = {
     description = "Ghidra utilities for analyzing PC firmware";
     homepage = "https://github.com/al3xtjames/ghidra-firmware-utils";
diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/ghidra-12.2.patch b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/ghidra-12.2.patch
new file mode 100644
index 000000000000..d40834aba69b
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/ghidra-12.2.patch
@@ -0,0 +1,26 @@
+diff --git a/src/main/java/firmware/cbfs/CBFSFileSystem.java b/src/main/java/firmware/cbfs/CBFSFileSystem.java
+index 217b4e9..ade8def 100644
+--- a/src/main/java/firmware/cbfs/CBFSFileSystem.java
++++ b/src/main/java/firmware/cbfs/CBFSFileSystem.java
+@@ -54,7 +54,7 @@ public void mount(ByteProvider provider, TaskMonitor monitor) throws IOException
+ 		monitor.setMessage("Mounting CBFS");
+ 		// Read each CBFS file.
+ 		while (reader.length() - reader.getPointerIndex() > 0) {
+-			monitor.checkCanceled();
++			monitor.checkCancelled();
+ 			monitor.setProgress(reader.getPointerIndex());
+ 
+ 			CBFSFile cbfsFile = new CBFSFile(reader);
+diff --git a/src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java b/src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java
+index 319b47b..369dd5b 100644
+--- a/src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java
++++ b/src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java
+@@ -104,7 +104,7 @@ public static long findNext(ByteProvider provider, long startOffset, TaskMonitor
+ 		long eofPos = provider.length() - UEFIFirmwareVolumeConstants.UEFI_FV_SIGNATURE_LEN;
+ 		long signaturePosition;
+ 		while ((signaturePosition = reader.getPointerIndex()) < eofPos) {
+-			monitor.checkCanceled();
++			monitor.checkCancelled();
+ 			monitor.setProgress(signaturePosition);
+ 
+ 			int signature = reader.readNextInt();
