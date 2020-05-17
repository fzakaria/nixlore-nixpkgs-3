From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] processing: make bytecode patch overridable
Date: Sun, 17 May 2020 22:26:57 +0000
Message-ID: <88034.patch.1b2a1c4318f6@nixpkgs.nixlore.dev>
In-Reply-To: <88034@nixpkgs.nixlore.dev>
References: <88034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88034/commits/1b2a1c4318f642532e5f3d8df5a3ee17cc075999
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abstracting out values from the bytecode patch / making it
toggleable guards against future changes breaking the derivation.
---
 .../graphics/processing/default.nix           | 84 ++++++++++++-------
 1 file changed, 54 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
index cbff2ab1bf5d..a9e252756d65 100644
--- a/pkgs/applications/graphics/processing/default.nix
+++ b/pkgs/applications/graphics/processing/default.nix
@@ -3,6 +3,8 @@
 let
   arch = "linux64";
   libs = (with xorg; [ libXext libX11 libXrender libXtst libXi libXxf86vm ]);
+  repeatString = n: str:
+    lib.concatStrings (lib.lists.map (lib.range 1 n) (lib.const str));
 in stdenv.mkDerivation rec {
   pname = "processing";
   version = "3.5.4";
@@ -47,36 +49,49 @@ in stdenv.mkDerivation rec {
   #     https://docs.oracle.com/javase/specs/jvms/se8/html/jvms-6.html
   # Patching binary files with `dd`:
   #     https://stackoverflow.com/a/5586379
-  buildPhase = ''
-    # `unzip` will need to make a directory named `processing`, but right now
-    # that's a shell script. Move it to the side and we'll move it back when
-    # we're done.
-    mv processing processing-bin
-
-    class="processing/app/platform/LinuxPlatform.class"
-    unzip lib/pde.jar "$class"
-
-    # Make sure the extracted class has the right checksum -- if
-    # `LinuxPlatform.class` changes in a future release, we'll need to
-    # recalculate the correct offset.
-    echo "b8ceb19e1c8d022f963d2abfb56abc02b5f037e32042f522e1f2663d0ee8f18d $class" \
-      | sha256sum --check
-
-    # Overwrite the 8 bytes / 4 instructions.
-    printf '\x00\x00\x00\x00\x00\x00\x00\x00' \
-      | dd of="$class" \
-           bs=1 \
-           seek=3230 \
-           conv=notrunc
-
-    # Update `LinuxPlatform.class` in the `.jar`.
-    zip lib/pde.jar -u "$class"
-
-    # Remove the temporary directory named `processing` and move the shell
-    # script named `processing` back to its original location.
-    rm -r processing
-    mv processing-bin processing
-  '';
+
+  notFondOfThisJVM = {
+    suppressPopup = true;
+    # Used by sha256sum -- can't be a base-32 Nix hash.
+    linuxPlatformSHA256 =
+      "b8ceb19e1c8d022f963d2abfb56abc02b5f037e32042f522e1f2663d0ee8f18d";
+    classToPatch = "processing/app/platform/LinuxPlatform.class";
+    bytesToOverwrite = 8;
+    startOverwritingAt = 3230;
+  };
+
+  buildPhase = with notFondOfThisJVM;
+    lib.optionalString suppressPopup
+    (let class = lib.escapeShellArg classToPatch;
+    in ''
+      # `unzip` will need to make a directory named `processing`, but right now
+      # that's a shell script. Move it to the side and we'll move it back when
+      # we're done.
+      mv processing processing-bin
+
+      unzip lib/pde.jar ${class}
+
+      # Make sure the extracted class has the right checksum -- if
+      # `LinuxPlatform.class` changes in a future release, we'll need to
+      # recalculate the correct offset.
+      echo ${linuxPlatformSHA256} ${class} \
+        | sha256sum --check
+
+      # Overwrite the 8 bytes / 4 instructions.
+      printf '${repeatString bytesToOverwrite "\\x00"}' \
+        | dd of=${class} \
+             bs=1 \
+             seek=${startOverwritingAt} \
+             conv=notrunc
+
+      # Update `LinuxPlatform.class` in the `.jar`.
+      zip lib/pde.jar -u ${class}
+
+      # Remove the temporary directory named `processing` and move the shell
+      # script named `processing` back to its original location.
+      rm -r processing
+      mv processing-bin processing
+    '');
 
   installPhase = ''
     mkdir -p $out/${pname}
@@ -131,7 +146,16 @@ in stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A language and IDE for electronic arts";
+    longDescription = ''
+      Processing is a flexible software sketchbook and a language for learning
+      how to code within the context of the visual arts. Since 2001, Processing
+      has promoted software literacy within the visual arts and visual literacy
+      within technology. There are tens of thousands of students, artists,
+      designers, researchers, and hobbyists who use Processing for learning and
+      prototyping.
+    '';
     homepage = "https://processing.org";
+    downloadPage = "https://processing.org/download/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
