From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] emacsPackagesNg: don't call `override` repeatedly
Date: Tue, 15 Dec 2015 18:41:41 +0000
Message-ID: <11750.patch.f7ce3cdddb9e@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/f7ce3cdddb9ef7d5d5470005b2c4a481748800af
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling override repeatedly obfuscates how the final package set is
actually constructed.
---
 pkgs/top-level/emacs-packages.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index ebd6464de5a1..cb6da618768c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -46,12 +46,7 @@ with lib.licenses;
 
 let
 
-  addMelpaPackages = scope: scope.override (super: melpaPackages);
-  addMelpaStablePackages = scope: scope.override (super: melpaStablePackages);
-  addElpaPackages = scope: scope.override (super: elpaPackages);
-  addOverrides = scope: scope.override packagesFun;
-
-  packagesFun = super: self: with self; {
+  packagesFun = self: with self; {
 
   inherit emacs melpaBuild trivialBuild;
 
@@ -2029,8 +2024,10 @@ let
   };
 
 in
-  addOverrides
-  (addElpaPackages
-  (addMelpaStablePackages
-  (addMelpaPackages
-  (lib.makeScope newScope (self: { inherit emacs; })))))
+  lib.makeScope newScope (self:
+    {}
+    // melpaPackages self
+    // melpaStablePackages self
+    // elpaPackages self
+    // packagesFun self
+  )
