From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.21.8-beta -> 0.22.0-beta
Date: Tue, 29 Dec 2026 18:58:55 +0000
Message-ID: <609063.patch.2fa4f9fb9cbb@nixpkgs.nixlore.dev>
In-Reply-To: <609063@nixpkgs.nixlore.dev>
References: <609063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609063/commits/2fa4f9fb9cbbbedc8c5bb9547c37197cebb6144c
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/604385.

Release: https://github.com/lightningnetwork/lnd/releases/tag/v0.22.0-beta

Not-cherry-picked-because: LND requires Go 1.27.5, but release-26.11 still packages Go 1.27.4, that is why we need a temporary override.
---
 pkgs/by-name/ln/lnd/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index b36509096b27..a0ed3314b7de 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -1,6 +1,8 @@
 {
-  buildGoModule,
+  buildGo127Module,
+  buildPackages,
   fetchFromGitHub,
+  fetchurl,
   lib,
   tags ? [
     # `RELEASE_TAGS` from https://github.com/lightningnetwork/lnd/blob/master/make/release_flags.mk
@@ -21,18 +23,32 @@
   ],
 }:
 
+let
+  # LND requires Go 1.27.5; release-26.11 still packages Go 1.27.4.
+  buildGoModule = buildGo127Module.override (
+    lib.optionalAttrs (lib.versionOlder buildPackages.go_1_27.version "1.27.5") {
+      go = buildPackages.go_1_27.overrideAttrs {
+        version = "1.27.5";
+        src = fetchurl {
+          url = "https://go.dev/dl/go1.27.5.src.tar.gz";
+          hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
+        };
+      };
+    }
+  );
+in
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.21.8-beta";
+  version = "0.22.0-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cWBNYM9PnsQ6/lThlINPfWvwNly8ixoYkWTXJBsbHvk=";
+    hash = "sha256-I3NXlnjxgozpyczg9eQq8YtwujL0eNlQ9KPBdKs3DxI=";
   };
 
-  vendorHash = "sha256-gcKnoxS0M26Jv1guEzQSUtGVr5I+8EBSrzRVU0pE1fU=";
+  vendorHash = "sha256-Mo4zI5q0yzo0GxTxUCDUqivDZ0YWTB0Y7IpjuoQ+Urc=";
 
   subPackages = [
     "cmd/lncli"
