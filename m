From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Partly fix initrd building for soname change
Date: Thu, 16 Aug 2018 08:36:25 +0000
Message-ID: <45105.patch.12b6e8455564@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105/commits/12b6e84555648f557b652ac3049003ec64ce488e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 2caab69cbb95..c61e8606c703 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -61,6 +61,13 @@ let
           ld*.so.?) continue;;
         esac
 
+        # $next might be an absolute path
+        if [ -f "$next" ]; then
+          echo "$next"
+          add_needed "$next"
+          continue
+        fi
+
         IFS=: read -ra paths <<< $rpath
         res=
         for path in "''${paths[@]}"; do
@@ -166,16 +173,25 @@ let
       stripDirs "$STRIP" "lib bin" "-s"
 
       # Run patchelf to make the programs refer to the copied libraries.
-      find $out/bin $out/lib -type f | while read i; do
+      ( find $out/bin -type f ; find $out/lib -type f -not -name "ld*" ) | while read i; do
         if ! test -L $i; then
-          nuke-refs -e $out $i
+          echo "patching $i..."
+          libs=$(patchelf --print-needed $i)
+          replacements=""
+          for library in $libs; do
+            [[ library = */ld* ]] && continue
+            replacements+="--replace-needed $library $(basename $library) "
+          done
+          patchelf $replacements $i || true
+          patchelf --set-rpath $out/lib $i || true
+          [[ $i = $out/bin/* ]] && patchelf --set-interpreter $out/lib/ld*.so.? $i || true
         fi
       done
 
-      find $out/bin -type f | while read i; do
+      # Remove any remaining refs to the outside
+      find $out/bin $out/lib -type f | while read i; do
         if ! test -L $i; then
-          echo "patching $i..."
-          patchelf --set-interpreter $out/lib/ld*.so.? --set-rpath $out/lib $i || true
+          nuke-refs -e $out $i
         fi
       done
 
