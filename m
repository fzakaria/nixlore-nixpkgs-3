From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] qemu_test: Move video encoder into own derivation
Date: Mon, 28 May 2018 07:07:45 +0000
Message-ID: <41165.patch.7566b3ea70de@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/7566b3ea70de7f7ddd0424b9bf1932e78eba073f
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we only want to run tests without actually encoding the videos, it
doesn't really make sense to pull in the FFmpeg dependency.

When debugging tests we can still either use the encoder manually or
simply append the .videos attribute in order to get the encoded videos
(which then of course will pull in the FFmpeg dependency).

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/lib/testing/video.nix                   |  2 +-
 .../virtualization/qemu/default.nix           | 25 +++++++++----------
 .../virtualization/qemu/nixos-test-ui.c       |  2 +-
 3 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/nixos/lib/testing/video.nix b/nixos/lib/testing/video.nix
index 09caae3f89cc..07a019ae11d9 100644
--- a/nixos/lib/testing/video.nix
+++ b/nixos/lib/testing/video.nix
@@ -3,7 +3,7 @@
 {
   passthru.videos = pkgs.runCommand "vm-test-run-${config.name}-videos" {
     src = config.test;
-    nativeBuildInputs = [ pkgs.qemu_test ];
+    nativeBuildInputs = [ pkgs.qemu_test.tools ];
   } ''
     mkdir -p "$out/nix-support"
     if [ -e "$src/nix-support/hydra-build-products" ]; then
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 41e3ab8e2c34..5f23aac0b055 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -42,16 +42,6 @@
 let
   hexagonSupport = hostCpuTargets == null || lib.elem "hexagon" hostCpuTargets;
 
-  videoEncoder = runCommandCC "nixos-test-encode-video" {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ ffmpeg_4 zlib ];
-    pkgconfigLibs = [
-      "libavformat" "libavcodec" "libavutil" "libswscale" "zlib"
-    ];
-  } ''
-    $CC -Wall $(pkg-config $pkgconfigLibs --libs --cflags) \
-      ${./encode-video.c} -o "$out"
-  '';
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -257,9 +247,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
   postInstall = ''
     ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
-  '' + lib.optionalString nixosTestRunner ''
-    install -vD ${lib.escapeShellArg videoEncoder} \
-      "$out/bin/nixos-test-encode-video"
   '';
 
   passthru = {
@@ -273,6 +260,18 @@ stdenv.mkDerivation (finalAttrs: {
       rev-prefix = "v";
       ignoredVersions = "(alpha|beta|rc).*";
     };
+  } // lib.optionalAttrs nixosTestRunner {
+    tools = runCommandCC "nixos-test-tools" {
+      nativeBuildInputs = [ pkg-config ];
+      buildInputs = [ ffmpeg_4 zlib ];
+      pkgconfigLibs = [
+        "libavformat" "libavcodec" "libavutil" "libswscale" "zlib"
+      ];
+    } ''
+      mkdir -p "$out/bin"
+      $CC -Wall $(pkg-config $pkgconfigLibs --libs --cflags) \
+        ${./encode-video.c} -o "$out/bin/nixos-test-encode-video"
+    '';
   };
 
   # Builds in ~3h with 2 cores, and ~20m with a big-parallel builder.
diff --git a/pkgs/applications/virtualization/qemu/nixos-test-ui.c b/pkgs/applications/virtualization/qemu/nixos-test-ui.c
index f6a44ee535e6..66ea21af4a2a 100644
--- a/pkgs/applications/virtualization/qemu/nixos-test-ui.c
+++ b/pkgs/applications/virtualization/qemu/nixos-test-ui.c
@@ -170,7 +170,7 @@ static void nixos_test_cleanup(void)
     "#\n" \
     "# In order to get this into a format that's actually watchable,\n" \
     "# please use the 'nixos-test-encode-video' binary from the\n" \
-    "# 'qemu_test' package to encode it into another video format.\n" \
+    "# 'qemu_test.tools' package to encode it into another video format.\n" \
     "#\n"
 #define HEADER_SIZE sizeof(HEADER) - 1
 
