From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] liblo: clean up packaging and adopt
Date: Wed, 09 Dec 2026 03:06:28 +0000
Message-ID: <599679.patch.cc53d7b38d35@nixpkgs.nixlore.dev>
In-Reply-To: <599679@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679/commits/cc53d7b38d35362acc2c60de638f587cd7800947
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/li/liblo/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index cfe4ba4f5147..28d999b7d966 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "liblo";
   version = "0.36";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "radarsat1";
     repo = "liblo";
@@ -25,11 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false; # fails 1 out of 3 tests
 
   meta = {
-    changelog = "https://liblo.sourceforge.net/NEWS.html";
-    description = "Lightweight library to handle the sending and receiving of messages according to the Open Sound Control (OSC) protocol";
-    homepage = "https://sourceforge.net/projects/liblo";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = with lib.platforms; linux ++ darwin;
+    description = "Lightweight library for Open Sound Control (OSC)";
+    homepage = "https://liblo.sourceforge.net/";
+    changelog = "https://github.com/radarsat1/liblo/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    platforms = with lib.platforms; unix ++ windows;
   };
 })
