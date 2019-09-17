From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/ihatemoney.nix: run nixpkgs-fmt
Date: Tue, 17 Sep 2019 16:04:24 +0000
Message-ID: <68973.patch.665fee312a03@nixpkgs.nixlore.dev>
In-Reply-To: <68973@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973/commits/665fee312a03aac0db9a61cc302a51626288c7c2
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now indentation is perfect
---
 nixos/tests/ihatemoney.nix | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/ihatemoney.nix b/nixos/tests/ihatemoney.nix
index 31e85aceccf2..14db17fe5e67 100644
--- a/nixos/tests/ihatemoney.nix
+++ b/nixos/tests/ihatemoney.nix
@@ -1,22 +1,24 @@
-{ system ? builtins.currentSystem,
-config ? {},
-pkgs ? import ../.. { inherit system config; }
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import ../.. { inherit system config; }
 }:
 
 let
   inherit (import ../lib/testing.nix { inherit system pkgs; }) makeTest;
-in map (backend: makeTest {
-  name = "ihatemoney-${backend}";
-  machine = { lib, ... }: {
-    services.ihatemoney = {
-      enable = true;
-      enablePublicProjectCreation = true;
-      inherit backend;
-      uwsgiConfig = {
-        http = ":8000";
-        };
+in
+map (
+  backend: makeTest {
+    name = "ihatemoney-${backend}";
+    machine = { lib, ... }: {
+      services.ihatemoney = {
+        enable = true;
+        enablePublicProjectCreation = true;
+        inherit backend;
+        uwsgiConfig = {
+          http = ":8000";
         };
-        boot.cleanTmpDir = true;
+      };
+      boot.cleanTmpDir = true;
       # ihatemoney needs a local smtp server otherwise project creation just crashes
       services.opensmtpd = {
         enable = true;
@@ -46,4 +48,5 @@ in map (backend: makeTest {
       die unless $timestamp eq $timestamp2;
       $machine->succeed("curl http://localhost:8000 | grep ihatemoney");
     '';
-  }) [ "sqlite" "postgresql" ]
+  }
+) [ "sqlite" "postgresql" ]
