From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] hackage-packages.nix: re-generate to fix ALUT
Date: Sat, 17 Jan 2015 11:00:13 +0000
Message-ID: <5812.patch.f49fa1f20b40@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/f49fa1f20b40655f14ec31b3683e617d279b95bc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1945d5510b50..8e3a7fd9d544 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -390,18 +390,18 @@ self: {
      }) {};
 
   "ALUT" = callPackage
-    ({ mkDerivation, alut, base, OpenAL, OpenGL }:
+    ({ mkDerivation, base, freealut, OpenAL, OpenGL }:
      mkDerivation {
        pname = "ALUT";
        version = "2.3.0.2";
        sha256 = "02kfyb4g7sfjfzqlddxqbjffrj4a0gfrzkisdpbj2lw67j1gq5dp";
        buildDepends = [ base OpenAL OpenGL ];
-       extraLibraries = [ alut ];
+       extraLibraries = [ freealut ];
        configureFlags = [ "-fusenativewindowslibraries" ];
        homepage = "https://github.com/haskell-openal/ALUT";
        description = "A binding for the OpenAL Utility Toolkit";
        license = stdenv.lib.licenses.bsd3;
-     }) { alut = null; };
+     }) {};
 
   "AMI" = callPackage
     ({ mkDerivation, base, bytestring, containers, mtl, network
