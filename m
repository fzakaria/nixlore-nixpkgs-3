From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] libsepol: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:47 +0000
Message-ID: <606748.patch.0f2271fc925f@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/0f2271fc925f8a4f924f8d9cabcce682212e5723
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022247.HI0L_2RJ8Vij-todiBhHVWcnJUF67xWKuMzFVd5co-w@z>

---
 pkgs/by-name/li/libsepol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index 3f43825e79be..a90d91a7b37d 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsepol";
-  version = "3.11";
+  version = "3.12.1";
   se_url = "https://github.com/SELinuxProject/selinux/releases/download";
 
   outputs = [
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/libsepol-${finalAttrs.version}.tar.gz";
-    hash = "sha256-efPSyI9Et+tc9U2XkuAyMil+F/l6F5Fj8nUAmaAPFk0=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/libsepol-${finalAttrs.version}.tar.gz";
+    hash = "sha256-y7v0hK5fH4x+zisES/ASLpUCaE60oGH1KoyitJ5ALmM=";
   };
 
   nativeBuildInputs = [ flex ];
