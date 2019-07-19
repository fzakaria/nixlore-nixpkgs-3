From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: add overrides for jsaddle-wkwebview
Date: Fri, 19 Jul 2019 01:57:34 +0000
Message-ID: <65048.patch.30a9da55a77f@nixpkgs.nixlore.dev>
In-Reply-To: <65048@nixpkgs.nixlore.dev>
References: <65048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65048/commits/30a9da55a77fa7410fa786d09dceee8ea3bfcdc2
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9d40b8d98a2c..9b5a1912ab43 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -586,4 +586,10 @@ self: super: builtins.intersectAttrs super {
   # Tests require internet
   dhall_1_24_0 = dontCheck super.dhall_1_24_0;
 
+  jsaddle-wkwebview = overrideCabal super.jsaddle-wkwebview (old: {
+    broken = false;
+    libraryFrameworkDepends = (old.libraryFrameworkDepends or [])
+                              ++ (with pkgs.darwin.apple_sdk.frameworks; [ Cocoa WebKit ]);
+  });
+
 }
