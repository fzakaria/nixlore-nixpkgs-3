From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] Add a 'pandoc' variant to the top-level that has no run-time dependencies on GHC or any other Haskell package.
Date: Mon, 02 Mar 2015 08:17:17 +0000
Message-ID: <6626.patch.085bdf876ac5@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/085bdf876ac5d75417956dbf8fcbc7194ff36e94
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2b1ff33fec3a02df288c3b749f487f885582f92)
---
 pkgs/top-level/all-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0f649301385..734650ffabd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2037,6 +2037,20 @@ let
 
   pal = callPackage ../tools/misc/pal { };
 
+  pandoc = with haskellPackages; pandoc.override {
+    cabal = cabal.override {
+      extension = self: super: {
+        configureFlags = super.configureFlags or "" + " -fembed_data_files";
+        buildTools = super.buildTools or [] ++ [hsb2hs];
+        enableSharedExecutables = false;
+        enableSharedLibraries = false;
+        isLibrary = false;
+        noHaddock = true;
+        postFixup = "rm -rf $out/lib $out/nix-support $out/share";
+      };
+    };
+  };
+
   panomatic = callPackage ../tools/graphics/panomatic { };
 
   par2cmdline = callPackage ../tools/networking/par2cmdline { };
