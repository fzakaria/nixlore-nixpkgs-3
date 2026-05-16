From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gprojector: use finalAttrs & add updateScript & mainProgram
Date: Sat, 16 May 2026 13:24:39 +0000
Message-ID: <520914.patch.efab991ceedf@nixpkgs.nixlore.dev>
In-Reply-To: <520914@nixpkgs.nixlore.dev>
References: <520914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520914/commits/efab991ceedfd8690c52a79368386208bc3c9410
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gprojector/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gprojector/package.nix b/pkgs/by-name/gp/gprojector/package.nix
index 2c35def7c2ad..1357613e412b 100644
--- a/pkgs/by-name/gp/gprojector/package.nix
+++ b/pkgs/by-name/gp/gprojector/package.nix
@@ -6,15 +6,16 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
+  writeScript,
   extraJavaArgs ? "-Xms512M -Xmx2000M",
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gprojector";
   version = "3.4.8";
 
   src = fetchzip {
-    url = "https://www.giss.nasa.gov/tools/gprojector/download/G.ProjectorJ-${version}.tgz";
+    url = "https://www.giss.nasa.gov/tools/gprojector/download/G.ProjectorJ-${finalAttrs.version}.tgz";
     hash = "sha256-56CWuPp9Nu63yGn13AAZrvwE1xvKDZ7Idjbn2hbk0sI=";
   };
 
@@ -23,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
       name = "gprojector";
       exec = "gprojector";
       desktopName = "G.Projector";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       categories = [ "Science" ];
       startupWMClass = "gov-nasa-giss-projector-GProjector";
     })
@@ -50,12 +51,22 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts
+    version="$(list-directory-versions --pname 'G.ProjectorJ' \
+      --url https://www.giss.nasa.gov/tools/gprojector/download/ \
+      | sort -V | tail -n1)"
+    update-source-version ${finalAttrs.pname} "$version"
+  '';
+
   meta = {
     description = "G.Projector transforms an input map image into any of about 200 global and regional map projections";
     homepage = "https://www.giss.nasa.gov/tools/gprojector/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    mainProgram = "gprojector";
     maintainers = with lib.maintainers; [ pentane ];
     license = lib.licenses.unfree;
     inherit (jre.meta) platforms;
   };
-}
+})
