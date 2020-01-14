From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! gns3: Fix python package not being pinned
Date: Tue, 14 Jan 2020 21:42:36 +0000
Message-ID: <77701.patch.023bdbf1ef7b@nixpkgs.nixlore.dev>
In-Reply-To: <77701@nixpkgs.nixlore.dev>
References: <77701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77701/commits/023bdbf1ef7b4f5679e02d9b39f3f579db57d25c
X-GitHub-Login: Alan01252
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/default.nix | 15 +++++-
 pkgs/applications/networking/gns3/gui.nix     | 29 +++--------
 pkgs/applications/networking/gns3/server.nix  | 49 ++-----------------
 3 files changed, 24 insertions(+), 69 deletions(-)

diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
index 71044bd0f181..2dae8377055f 100644
--- a/pkgs/applications/networking/gns3/default.nix
+++ b/pkgs/applications/networking/gns3/default.nix
@@ -7,8 +7,19 @@ let
     let version = if args.stable then stableVersion else previewVersion;
         branch = if args.stable then "stable" else "preview";
     in args // { inherit version branch; };
-  mkGui = args: callPackage (import ./gui.nix (addVersion args)) { };
-  mkServer = args: callPackage (import ./server.nix (addVersion args)) { };
+  extraArgs = {
+    mkOverride = attrname: version: sha256:
+      self: super: {
+        ${attrname} = super.${attrname}.overridePythonAttrs (oldAttrs: {
+          inherit version;
+          src = oldAttrs.src.override {
+            inherit version sha256;
+          };
+        });
+      };
+  };
+  mkGui = args: callPackage (import ./gui.nix (addVersion args // extraArgs)) { };
+  mkServer = args: callPackage (import ./server.nix (addVersion args // extraArgs)) { };
   guiSrcHash = "1yxwbz93x9hn5y6dir8v7bdfsmfgppvjg4z88l8gx82hhf2476fx";
   serverSrcHash = "1d3m8qrz82g8ii6q6j015wqwp6j0415fbqbjvw43zhdx5mnn962d";
 in {
diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
index e0dc850921b4..2d462d5c11d0 100644
--- a/pkgs/applications/networking/gns3/gui.nix
+++ b/pkgs/applications/networking/gns3/gui.nix
@@ -1,36 +1,19 @@
-# This package required qt5Full to launch
-{ stable, branch, version, sha256Hash }:
+{ stable, branch, version, sha256Hash, mkOverride }:
 
-{ lib, stdenv, python3, fetchFromGitHub 
-, packageOverrides ? self: super: {
-
-}}:
+{ lib, stdenv, python3, fetchFromGitHub }:
 
 let
-
+  # TODO: This package requires qt5Full to launch
   defaultOverrides = [
-        (mkOverride "psutil" "5.6.3"
+    (mkOverride "psutil" "5.6.3"
       "1wv31zly44qj0rp2acg58xbnc7bf6ffyadasq093l455q30qafl6")
-        (mkOverride "jsonschema" "5.6.3"
+    (mkOverride "jsonschema" "2.6.0"
       "00kf3zmpp9ya4sydffpifn0j0mzm342a2vzh82p6r0vh10cg7xbg")
   ];
 
-  mkOverride = attrname: version: sha256:
-    self: super: {
-      ${attrname} = super.${attrname}.overridePythonAttrs (oldAttrs: {
-        inherit version;
-        src = oldAttrs.src.override {
-          inherit version sha256;
-        };
-
-      });
-    };
-
   python = python3.override {
-    # Put packageOverrides at the start so they are applied after defaultOverrides
-    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
+    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) defaultOverrides;
   };
-    
 in python.pkgs.buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "gns3-gui";
diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index 33fd8635bc7f..beeac9d02936 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -1,57 +1,18 @@
-{ stable, branch, version, sha256Hash }:
+{ stable, branch, version, sha256Hash, mkOverride }:
 
-{ lib, stdenv, python3, fetchFromGitHub
-, packageOverrides ? self: super: {
-}}:
+{ lib, stdenv, python3, fetchFromGitHub }:
 
 let
   defaultOverrides = [
-        (mkOverride "psutil" "5.6.3"
+    (mkOverride "psutil" "5.6.3"
       "1wv31zly44qj0rp2acg58xbnc7bf6ffyadasq093l455q30qafl6")
-        (mkOverride "jsonschema" "5.6.3"
+    (mkOverride "jsonschema" "2.6.0"
       "00kf3zmpp9ya4sydffpifn0j0mzm342a2vzh82p6r0vh10cg7xbg")
-        (mkOverride "aiohttp" "3.6.2"
-        "09pkw6f1790prnrq0k8cqgnf1qy57ll8lpmc6kld09q7zw4vi6i5")
   ];
 
-  mkOverride = attrname: version: sha256:
-    self: super: {
-      ${attrname} = super.${attrname}.overridePythonAttrs (oldAttrs: {
-        inherit version;
-        src = oldAttrs.src.override {
-          inherit version sha256;
-        };
-        checkPhase = (
-          # Match unstable branch, cookiejar missing from python packages..
-          if attrname == "aiohttp" then ''
-                 cd tests
-                    pytest -k "not get_valid_log_format_exc \
-                    and not test_access_logger_atoms \
-                    and not aiohttp_request_coroutine \
-                    and not server_close_keepalive_connection \
-                    and not connector \
-                    and not client_disconnect \
-                    and not handle_keepalive_on_closed_connection \
-                    and not proxy_https_bad_response \
-                    and not partially_applied_handler \
-                    and not middleware" \
-                  --ignore=test_connector.py \
-                  --ignore=test_cookiejar.py
-            ''
-            else if attrname == "jsonschema" then
-              oldAttrs.checkPhase
-            else 
-              ''''
-        );
-      });
-    };
-
   python = python3.override {
-    # Put packageOverrides at the start so they are applied after defaultOverrides
-    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
+    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) defaultOverrides;
   };
-    
-
 in python.pkgs.buildPythonPackage {
   pname = "gns3-server";
   inherit version;
