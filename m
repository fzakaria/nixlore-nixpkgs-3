From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: disable failing test on darwin
Date: Wed, 30 Dec 2026 16:59:58 +0000
Message-ID: <609501.patch.dcb44a67b25f@nixpkgs.nixlore.dev>
In-Reply-To: <609501@nixpkgs.nixlore.dev>
References: <609501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609501/commits/dcb44a67b25f5162f78f940c8240b3b66d112d0c
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geos/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 7d34f8ee7afb..cb6adf8ec124 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  checkFlags =
+    # Floating point exceptions (FE_INVALID) on MacOS
+    # https://github.com/libgeos/geos/issues/1492
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "ARGS=-E unit-geom-Envelope"
+    ];
+
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     geos = callPackage ./tests.nix { geos = finalAttrs.finalPackage; };
