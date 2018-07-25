From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python-docs: fix override examples
Date: Wed, 25 Jul 2018 19:38:50 +0000
Message-ID: <44104.patch.fa01100f4069@nixpkgs.nixlore.dev>
In-Reply-To: <44104@nixpkgs.nixlore.dev>
References: <44104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44104/commits/fa01100f4069b1a493e3d100c54a0bc1f69d2be2
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use example package `zerobin` instead of `bepasty-server` which
is no longer part of python-packages.
This fixes the examples for current nixpkgs versions.
---
 doc/languages-frameworks/python.section.md | 23 +++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index b42d2e67bcf5..410c8e20044f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1009,11 +1009,11 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
   nixpkgs.config.packageOverrides = super: {
     python = super.python.override {
       packageOverrides = python-self: python-super: {
-        bepasty-server = python-super.bepasty-server.overrideAttrs (oldAttrs: {
+        zerobin = python-super.zerobin.overrideAttrs (oldAttrs: {
           src = super.fetchgit {
-            url = "https://github.com/bepasty/bepasty-server";
-            rev = "e2516e8cf4f2afb5185337073607eb9e84a61d2d";
-            sha256 = "9ziqshmsf0rjvdhhca55sm0x8jz76fsf2q4rwh4m6lpcf8wr0nps";
+            url = "https://github.com/sametmax/0bin";
+            rev = "a344dbb18fe7a855d0742b9a1cede7ce423b34ec";
+            sha256 = "16d769kmnrpbdr0ph0whyf4yff5df6zi4kmwx7sz1d3r6c8p6xji";
           };
         });
       };
@@ -1021,7 +1021,8 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
   };
 ```
 
-If you are using the `bepasty-server` package somewhere, for example in `systemPackages` or indirectly from `services.bepasty`, then a `nixos-rebuild switch` will rebuild the system but with the `bepasty-server` package using a different `src` attribute. This way one can modify `python` based software/libraries easily.
+`pythonPackages.zerobin` is now globally overriden. All packages and also the
+`zerobin` NixOS service use the new definition.
 Note that `python-super` refers to the old package set and `python-self`
 to the new, overridden version.
 
@@ -1030,7 +1031,7 @@ To modify only a Python package set instead of a whole Python derivation, use th
 ```nix
   myPythonPackages = pythonPackages.override {
     overrides = self: super: {
-      bepasty-server = ...;
+      zerobin = ...;
     };
   }
 ```
@@ -1044,11 +1045,11 @@ self: super:
 {
   python = super.python.override {
     packageOverrides = python-self: python-super: {
-      bepasty-server = python-super.bepasty-server.overrideAttrs (oldAttrs: {
-        src = self.pkgs.fetchgit {
-          url = "https://github.com/bepasty/bepasty-server";
-          rev = "e2516e8cf4f2afb5185337073607eb9e84a61d2d";
-          sha256 = "9ziqshmsf0rjvdhhca55sm0x8jz76fsf2q4rwh4m6lpcf8wr0nps";
+      zerobin = python-super.zerobin.overrideAttrs (oldAttrs: {
+        src = super.fetchgit {
+          url = "https://github.com/sametmax/0bin";
+          rev = "a344dbb18fe7a855d0742b9a1cede7ce423b34ec";
+          sha256 = "16d769kmnrpbdr0ph0whyf4yff5df6zi4kmwx7sz1d3r6c8p6xji";
         };
       });
     };
