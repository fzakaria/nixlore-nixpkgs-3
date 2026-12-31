From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publii: 0.48.2 -> 0.48.4
Date: Thu, 31 Dec 2026 08:01:25 +0000
Message-ID: <609739.patch.408add15cca1@nixpkgs.nixlore.dev>
In-Reply-To: <609739@nixpkgs.nixlore.dev>
References: <609739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609739/commits/408add15cca1da5a8a52e88ea7f219bc3fe8efc4
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index 42e5ece3c0c7..df612854846a 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "publii";
-  version = "0.48.2";
+  version = "0.48.4";
 
   src = fetchurl {
     url = "https://getpublii.com/download/Publii-${finalAttrs.version}.deb";
-    hash = "sha256-WRC6arcO8cipJzRMWiHjdXDERS/HggWcjhDNsP8PJT8=";
+    hash = "sha256-fehTGaZXPeSZmlxOpdocCJ1Fks38ZoAtQcNlfWOmEMk=";
   };
 
   dontConfigure = true;
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     mv usr/share $out
 
     # Launch through the wrapper on PATH instead of the original /opt path.
-    substituteInPlace $out/share/applications/Publii.desktop \
+    substituteInPlace $out/share/applications/publii.desktop \
       --replace-fail 'Exec=/opt/Publii/Publii' 'Exec=Publii'
 
     # The prebuilt Electron app lives in /opt/Publii in the .deb; keep that
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://getpublii.com";
     changelog = "https://github.com/getpublii/publii/releases";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ amz-x ];
+    maintainers = [ lib.maintainers.amz-x ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
