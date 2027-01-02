From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.dolphin: add updateScript
Date: Sat, 02 Jan 2027 08:54:42 +0000
Message-ID: <610491.patch.77260e7a0c13@nixpkgs.nixlore.dev>
In-Reply-To: <610491@nixpkgs.nixlore.dev>
References: <610491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610491/commits/77260e7a0c13e21979b938216edf2ea835cbfa12
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libretroPackages/cores/dolphin.nix     | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index 054c971c90c6..8056f2148a3b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -3,7 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  common-updater-scripts,
   curl,
+  gawk,
   glslang,
   libevdev,
   libGL,
@@ -16,11 +18,14 @@
   libxinerama,
   libxrandr,
   mkLibretroCore,
+  nix,
   pkg-config,
   udev,
+  unstableGitUpdater,
+  writeShellApplication,
 }:
 let
-  # Keep in sync with GIT_TAG in Externals/mGBA/CMakeLists.txt
+  # Kept in sync with GIT_TAG in Externals/mGBA/CMakeLists.txt by the updateScript below
   mgba-src = fetchFromGitHub {
     owner = "mgba-emu";
     repo = "mgba";
@@ -85,6 +90,35 @@ mkLibretroCore {
     (cmakeFeature "FETCHCONTENT_SOURCE_DIR_MGBA" "${mgba-src}")
   ];
 
+  passthru = {
+    inherit mgba-src; # For updateScript to use.
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-libretro-dolphin";
+      runtimeInputs = [
+        common-updater-scripts
+        gawk
+        nix
+      ];
+      text = ''
+        ${lib.escapeShellArgs (unstableGitUpdater {
+          hardcodeZeroVersion = true;
+        })}
+
+        src=$(nix-build --no-out-link -A "$UPDATE_NIX_ATTR_PATH.src")
+        rev=$(awk '$1 == "GIT_TAG" { print $2 }' "$src/Externals/mGBA/CMakeLists.txt")
+        if [[ ! "$rev" =~ ^[0-9a-f]{40}$ ]]; then
+          echo "error: expected one commit hash as GIT_TAG in Externals/mGBA/CMakeLists.txt, got '$rev'" >&2
+          exit 1
+        fi
+
+        if [[ "$rev" != "$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.mgba-src.rev")" ]]; then
+          update-source-version "$UPDATE_NIX_ATTR_PATH" --ignore-same-version --source-key=mgba-src --rev="$rev"
+        fi
+      '';
+    });
+  };
+
   meta = {
     description = "Port of Dolphin to libretro";
     homepage = "https://github.com/libretro/dolphin";
