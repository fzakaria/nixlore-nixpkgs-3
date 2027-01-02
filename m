From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra-extensions.ghidra-firmware-utils: add a test
Date: Sat, 02 Jan 2027 13:22:44 +0000
Message-ID: <610554.patch.998a1e25dab4@nixpkgs.nixlore.dev>
In-Reply-To: <610554@nixpkgs.nixlore.dev>
References: <610554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610554/commits/998a1e25dab462ed0973f26a41943ba1b1d4739d
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/gh/ghidra/extensions.nix         |  4 +-
 .../ghidra-firmware-utils/default.nix         |  7 +++
 .../test-scripts/ExtractImages.java           | 39 +++++++++++++++
 .../extensions/ghidra-firmware-utils/test.nix | 48 +++++++++++++++++++
 4 files changed, 97 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test-scripts/ExtractImages.java
 create mode 100644 pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test.nix

diff --git a/pkgs/by-name/gh/ghidra/extensions.nix b/pkgs/by-name/gh/ghidra/extensions.nix
index 8f6c203870d0..fcfef694235e 100644
--- a/pkgs/by-name/gh/ghidra/extensions.nix
+++ b/pkgs/by-name/gh/ghidra/extensions.nix
@@ -19,7 +19,9 @@ lib.makeScope newScope (self: {
     inherit ghidra;
   };
 
-  ghidra-firmware-utils = self.callPackage ./extensions/ghidra-firmware-utils { };
+  ghidra-firmware-utils = self.callPackage ./extensions/ghidra-firmware-utils {
+    inherit ghidra;
+  };
 
   ghidra-golanganalyzerextension = self.callPackage ./extensions/ghidra-golanganalyzerextension { };
 
diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
index 3bf624c69542..1e08873a1f25 100644
--- a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
@@ -1,6 +1,8 @@
 {
   buildGhidraExtension,
+  callPackage,
   fetchFromGitHub,
+  ghidra,
   lib,
 }:
 buildGhidraExtension (finalAttrs: {
@@ -16,6 +18,11 @@ buildGhidraExtension (finalAttrs: {
 
   patches = [ ./ghidra-12.2.patch ];
 
+  passthru.tests.extract-images = callPackage ./test.nix {
+    inherit ghidra;
+    ghidra-firmware-utils = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Ghidra utilities for analyzing PC firmware";
     homepage = "https://github.com/al3xtjames/ghidra-firmware-utils";
diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test-scripts/ExtractImages.java b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test-scripts/ExtractImages.java
new file mode 100644
index 000000000000..2111b53725b8
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test-scripts/ExtractImages.java
@@ -0,0 +1,39 @@
+import java.io.File;
+import java.io.InputStream;
+import java.nio.file.Files;
+import java.nio.file.Path;
+
+import ghidra.app.script.GhidraScript;
+import ghidra.formats.gfilesystem.*;
+
+// Arguments: pairs of a firmware image and the directory to extract it to
+public class ExtractImages extends GhidraScript {
+	@Override
+	public void run() throws Exception {
+		String[] args = getScriptArgs();
+		FileSystemService service = FileSystemService.getInstance();
+		for (int i = 0; i < args.length; i += 2) {
+			FSRL image = service.getLocalFSRL(new File(args[i]));
+			try (FileSystemRef ref = service.probeFileForFilesystem(image, monitor, null)) {
+				if (ref == null) {
+					throw new Exception("No file system found in " + args[i]);
+				}
+				extract(ref.getFilesystem(), null, Path.of(args[i + 1]));
+			}
+		}
+	}
+
+	private void extract(GFileSystem fs, GFile directory, Path target) throws Exception {
+		Files.createDirectories(target);
+		for (GFile file : fs.getListing(directory)) {
+			Path path = target.resolve(file.getName());
+			if (file.isDirectory()) {
+				extract(fs, file, path);
+				continue;
+			}
+			try (InputStream content = fs.getInputStream(file, monitor)) {
+				Files.copy(content, path);
+			}
+		}
+	}
+}
diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test.nix b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test.nix
new file mode 100644
index 000000000000..804e377805c1
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/test.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  runCommand,
+  coreboot-utils,
+  OVMF,
+  ghidra,
+  ghidra-firmware-utils,
+}:
+
+runCommand "ghidra-firmware-utils-test"
+  {
+    nativeBuildInputs = [
+      coreboot-utils
+      (ghidra.withExtensions (_: [ ghidra-firmware-utils ]))
+    ];
+    meta.platforms = lib.platforms.linux;
+  }
+  ''
+    export HOME=$(mktemp -d)
+
+    echo "hello from cbfs" > hello.txt
+    echo "FLASH 64K { FMAP 4K COREBOOT(CBFS) }" > layout.fmd
+    fmaptool layout.fmd layout.fmap
+    cbfstool coreboot.rom create -M layout.fmap
+    cbfstool coreboot.rom add-master-header
+    cbfstool coreboot.rom add -f hello.txt -n hello.txt -t raw
+    cbfstool coreboot.rom read -r COREBOOT -f coreboot.cbfs
+
+    # analyzeHeadless exits successfully even if the script throws, so check the extracted files
+    mkdir project
+    ghidra-analyzeHeadless project test \
+      -scriptPath ${./test-scripts} \
+      -preScript ExtractImages.java \
+        "$PWD/coreboot.rom" "$PWD/fmap" \
+        "$PWD/coreboot.cbfs" "$PWD/cbfs" \
+        ${OVMF.fd}/FV/OVMF_CODE.fd "$PWD/uefi"
+
+    cmp coreboot.cbfs fmap/COREBOOT
+    cmp hello.txt cbfs/hello.txt
+
+    # SecMain is stored uncompressed, DxeCore in an LZMA-compressed volume
+    for module in SecMain DxeCore; do
+      image=$(find uefi -path "*- $module/PE32 Image Section")
+      [[ $(head -c 2 "$image") == MZ ]]
+    done
+
+    touch $out
+  ''
