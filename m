From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] libsepol: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:41:38 +0000
Message-ID: <606769.patch.2088b8fb195e@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/2088b8fb195e3196b8deb14ff8cb3ebc9aa2a624
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f2271fc925f8a4f924f8d9cabcce682212e5723)
---
 pkgs/by-name/li/libsepol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index 42fb94303f6f..7f5a161d7b38 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsepol";
-  version = "3.11";
+  version = "3.12.1";
   se_url = "https://github.com/SELinuxProject/selinux/releases/download";
 
   outputs = [
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/libsepol-${finalAttrs.version}.tar.gz";
-    hash = "sha256-efPSyI9Et+tc9U2XkuAyMil+F/l6F5Fj8nUAmaAPFk0=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/libsepol-${finalAttrs.version}.tar.gz";
+    hash = "sha256-y7v0hK5fH4x+zisES/ASLpUCaE60oGH1KoyitJ5ALmM=";
   };
 
   nativeBuildInputs = [ flex ];
