From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobufc: enableParallelBuilding = true
Date: Sun, 27 Dec 2026 00:01:01 +0000
Message-ID: <607820.patch.3d7cb670063f@nixpkgs.nixlore.dev>
In-Reply-To: <607820@nixpkgs.nixlore.dev>
References: <607820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607820/commits/3d7cb670063fb62a8ffbd28f4743a73df9fa7824
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built fine with 2 threads on an old 2-core machine, and with 40+ threads on a more modern one. Shaves off ~ 3 minutes on the former, ~ 1.75 minutes on the latter.
---
 pkgs/by-name/pr/protobufc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/protobufc/package.nix b/pkgs/by-name/pr/protobufc/package.nix
index 2865664b85de..bf1c995d9173 100644
--- a/pkgs/by-name/pr/protobufc/package.nix
+++ b/pkgs/by-name/pr/protobufc/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  enableParallelBuilding = true;
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
