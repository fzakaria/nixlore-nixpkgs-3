From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubberband: separateDebugInfo
Date: Sat, 19 Dec 2026 11:14:47 +0000
Message-ID: <604611.patch.901b1cf5088e@nixpkgs.nixlore.dev>
In-Reply-To: <604611@nixpkgs.nixlore.dev>
References: <604611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604611/commits/901b1cf5088e92f7ac37664929d016c7a50f90fd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of just stipping symbols move them into a sperate output
---
 pkgs/by-name/ru/rubberband/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 42723135ac93..8a606f88a6db 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  separateDebugInfo = true;
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
