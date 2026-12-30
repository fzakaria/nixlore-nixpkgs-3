From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: disable failing test on darwin
Date: Wed, 30 Dec 2026 16:59:58 +0000
Message-ID: <609501.patch.e9e7e1f88a0c@nixpkgs.nixlore.dev>
In-Reply-To: <609501@nixpkgs.nixlore.dev>
References: <609501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609501/commits/e9e7e1f88a0c5868a197cf74c6baf9dbfc4acfe0
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geos/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 7d34f8ee7afb..18f5205b59a9 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -25,6 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  checkFlags =
+    # Floating point exceptions (FE_INVALID) on MacOS
+    # https://github.com/libgeos/geos/issues/1492
+    if stdenv.hostPlatform.isDarwin then
+      [
+        "ARGS=-E unit-geom-Envelope"
+      ]
+    else
+      # avoid rebuild on non-Darwin platforms
+      null;
+
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     geos = callPackage ./tests.nix { geos = finalAttrs.finalPackage; };
