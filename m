From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.tkinter-gl: declare as `null` (like `tkinter`)
Date: Sat, 19 Dec 2026 20:28:32 +0000
Message-ID: <604790.patch.e1f2ccd67d3e@nixpkgs.nixlore.dev>
In-Reply-To: <604790@nixpkgs.nixlore.dev>
References: <604790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604790/commits/e1f2ccd67d3e98a5fa3088f1445df1ec2029e958
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval on `master` fails as:

```
nix eval --impure --expr 'with import ./. {}; pypy3Packages.tkinter-gl'
«error: expected a set but found null: null»
```
---
 pkgs/top-level/python-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f871e922c2c3..f2410a5b0da9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21320,10 +21320,14 @@ self: super: with self; {
         tk = if pythonAtLeast "3.14" then pkgs.tk-9_0 else pkgs.tk-8_6;
       };
 
-  tkinter-gl = callPackage ../development/python-modules/tkinter-gl {
-    inherit (pkgs) mesa;
-    inherit (pkgs.tclPackages.override { inherit (tkinter) tcl tk; }) tkgl;
-  };
+  tkinter-gl =
+    if isPyPy then
+      null
+    else
+      callPackage ../development/python-modules/tkinter-gl {
+        inherit (pkgs) mesa;
+        inherit (pkgs.tclPackages.override { inherit (tkinter) tcl tk; }) tkgl;
+      };
 
   tld = callPackage ../development/python-modules/tld { };
 
