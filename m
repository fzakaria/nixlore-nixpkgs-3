From: "Amanjeev Sethi" <aj@amanjeev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains toolbox
Date: Sat, 25 Apr 2020 18:57:28 +0000
Message-ID: <86020.patch.880632938976@nixpkgs.nixlore.dev>
In-Reply-To: <86020@nixpkgs.nixlore.dev>
References: <86020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86020/commits/88063293897682f903003d24c05a01630a5a3d83
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index f37ab945465a..259c6e29c30e 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -79,9 +79,10 @@ let
     });
 
   buildJetBrainsToolbox = { name, version, src, license, description, wmClass, ... }:
-    (mkJetBrainsProduct {
+    lib.overrideDerivation (mkJetBrainsProduct {
       inherit name version src wmClass jdk;
-      product = "Toolbox App";
+      product = "Toolbox";
+
       meta = with stdenv.lib; {
         homepage = "https://www.jetbrains.com/toolbox-app/";
         inherit description license;
@@ -89,6 +90,15 @@ let
         maintainers = with maintainers; [ loskutov ];
         platforms = platforms.linux;
       };
+    }) (attrs: {
+      patchPhase = ("") +  optionalString (stdenv.isLinux) ''
+        echo "Empty patchPhase";
+      '';
+
+      installPhase = ''
+        mkdir -p $out/{bin,share}
+        cp -a . $out/bin
+      '';
     });
 
   buildDataGrip = { name, version, src, license, description, wmClass, ... }:
@@ -275,7 +285,6 @@ in
   };
 
   toolbox = buildJetBrainsToolbox rec {
-    # https://download.jetbrains.com/toolbox/jetbrains-toolbox-1.17.6802.tar.gz
     name = "jetbrains-toolbox-${version}";
     version = "1.17.6802";
     description = "Manage your tools the easy way";
