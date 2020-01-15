From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Wed, 15 Jan 2020 01:58:20 +0000
Message-ID: <77424.c574459710@nixpkgs.nixlore.dev>
In-Reply-To: <77424@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#issuecomment-574459710
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> otherwise LGTM

this are the changes made in the last update

```diff
diff --git a/pkgs/development/tools/prospector/default.nix b/pkgs/development/tools/prospector/default.nix
index b639734f7d7..38472ce86f0 100644
--- a/pkgs/development/tools/prospector/default.nix
+++ b/pkgs/development/tools/prospector/default.nix
@@ -15,16 +15,11 @@ let
       });
     };
   };
+  setoptconf = py.pkgs.callPackage ./setoptconf.nix { };
 in
 
 with py.pkgs;
 
-let
-  setoptconf = callPackage ./setoptconf.nix {
-    inherit lib buildPythonPackage fetchPypi;
-  };
-in
-
 buildPythonApplication rec {
   pname = "prospector";
   version = "1.2.0";
@@ -68,11 +63,11 @@ buildPythonApplication rec {
     setoptconf
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Tool to analyse Python code and output information about errors, potential problems, convention violations and complexity";
     homepage = "https://github.com/PyCQA/prospector";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
+    license = licenses.gpl2;
+    maintainers = with maintainers; [
       kamadorueda
     ];
   };
```
