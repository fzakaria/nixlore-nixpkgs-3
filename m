From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wrapOBS: use makeBinaryWrapper, pname and version
Date: Wed, 16 Dec 2026 06:31:37 +0000
Message-ID: <603079.patch.5f336e0c6d24@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079/commits/5f336e0c6d24e2de1e90941b8a2fa93c2176812c
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also describe both plugin layouts in the breadcrumb README.
---
 pkgs/by-name/ob/obs-studio/wrapper.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio/wrapper.nix b/pkgs/by-name/ob/obs-studio/wrapper.nix
index 664e196aa14d..5f3a5fbf9859 100644
--- a/pkgs/by-name/ob/obs-studio/wrapper.nix
+++ b/pkgs/by-name/ob/obs-studio/wrapper.nix
@@ -4,7 +4,6 @@
   stdenvNoCC,
   obs-studio,
   symlinkJoin,
-  makeWrapper,
   makeBinaryWrapper,
 }:
 
@@ -22,7 +21,8 @@ if stdenv.hostPlatform.isDarwin then
   # from the bundle it runs from, which has copies of obs-studio's
   # executables and links to the rest of its bundle.
   stdenvNoCC.mkDerivation {
-    name = "wrapped-${obs-studio.name}";
+    pname = "wrapped-${obs-studio.pname}";
+    inherit (obs-studio) version;
 
     nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -67,9 +67,10 @@ if stdenv.hostPlatform.isDarwin then
   }
 else
   symlinkJoin {
-    name = "wrapped-${obs-studio.name}";
+    pname = "wrapped-${obs-studio.pname}";
+    inherit (obs-studio) version;
 
-    nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
     paths = [ obs-studio ] ++ plugins;
 
     postBuild =
@@ -108,10 +109,13 @@ else
 
         ${lib.concatStringsSep " " wrapCommandLine}
 
-        # Remove unused obs-plugins dir to not cause confusion
+        # The plugins' data is found through the variables above, not here
         rm -rf $out/share/obs/obs-plugins
-        # Leave some breadcrumbs
-        echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
+        cat > $out/share/obs/obs-plugins-README <<EOF
+        Plugins in the legacy layout are at ${pluginsJoined}/lib/obs-plugins,
+        with their data at ${pluginsJoined}/share/obs/obs-plugins.
+        Plugins in the new layout are at $out/lib/obs-studio-plugins.
+        EOF
       '';
 
     inherit (obs-studio) meta;
