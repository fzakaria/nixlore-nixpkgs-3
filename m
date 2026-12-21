From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] antares: 0.7.35 -> 1.0.0
Date: Mon, 21 Dec 2026 21:34:12 +0000
Message-ID: <605724.patch.fbe378f79258@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/fbe378f7925881323b555cf90620791b2e31b31e
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antares/package.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index 76d0112d1043..4590bd2fb4eb 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -6,31 +6,31 @@
   nodejs_26,
   makeDesktopItem,
   copyDesktopItems,
-  icoutils,
   fetchpatch2,
 }:
 
 buildNpmPackage rec {
   pname = "antares";
-  version = "0.7.35";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "antares-sql";
     repo = "antares";
     tag = "v${version}";
-    hash = "sha256-A/ievIKXfFGu90aijxhmEWvfg2RqDtd7AtU+iyma3lU=";
+    hash = "sha256-CQUAFVvVs6csbxOrkG9z7/oQ6v+ZSB7xMocdVeYzWBI=";
   };
 
-  npmDepsHash = "sha256-fx/qwz3znXkLi81VLW2tB7TAZGO4M1dkzjzKcj3M4NA=";
+  npmDepsHash = "sha256-UQBB25StXno3utJX3mNZIC+K0hwtiQ2+NB8DVw+O0MA=";
 
   patches = [
     # Since version 0.7.28, package-lock is not updated properly so this patch update it to be able to build the package
     # This patch will probably be removed in the next version
     # If it does not build without it, you just need to do a npm update in the antares project and copy the patch
-    # https://github.com/antares-sql/antares/pull/1050
+    # Backport of the following PR to 1.0.0, as develop has a different lockfile:
+    # https://github.com/antares-sql/antares/pull/1092
     (fetchpatch2 {
-      url = "https://github.com/antares-sql/antares/commit/8fda56b28892dbaab2cbab0fee2db096bc4930c4.patch?full_index=1";
-      hash = "sha256-uDOEcakBuhbznb7eonJW2NC8QQX4HYR+6+Xa3TO6kFU=";
+      url = "https://github.com/hatch01/antares/commit/f5fe762e240992193cbad1c27e084e155fbd07df.patch?full_index=1";
+      hash = "sha256-3g3mvAx5UA1RhKudwZxQpVt+hj27bYaGEmBGo2PCH14=";
     })
   ];
 
@@ -40,7 +40,6 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     copyDesktopItems
-    icoutils
   ];
 
   npmBuildScript = "compile";
@@ -53,15 +52,13 @@ buildNpmPackage rec {
     find -name "*.ts" | xargs rm -f
     makeWrapper ${lib.getExe electron} $out/bin/antares \
       --add-flags $out/lib/node_modules/antares/main.js
+    for icon in assets/linux/*.png; do
+      size=$(basename "$icon" .png)
+      install -Dm644 "$icon" "$out/share/icons/hicolor/$size/apps/antares.png"
+    done
     runHook postInstall
-
-    # Install icon files
-    mkdir -pv $out/share/icon/
-    icotool -x assets/icon.ico
-    cp icon_1_256x256x32.png $out/share/icon/antares.png
   '';
 
-  npmFlags = [ "--legacy-peer-deps" ];
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
 
