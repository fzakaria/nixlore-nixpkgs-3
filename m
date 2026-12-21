From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.rq: 3.1 -> 3.1
Date: Mon, 21 Dec 2026 21:33:41 +0000
Message-ID: <605723.patch.1e5f2746e097@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723/commits/1e5f2746e097436c519660624bc583993dfe62f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221213341.hS7r1Tr_C0Cyi9QwEiIp7fIGEUDSjjLKdnVLYufSKMs@z>

https://github.com/rq/rq/releases/tag/v3.1
---
 pkgs/development/python-modules/rq/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 6c5badf8b84b..153bcada1d30 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   stdenv,
   fetchFromGitHub,
   buildPythonPackage,
@@ -23,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rq";
-  version = "2.12";
+  version = "3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "rq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EGgOeATfuRONPxfbgBqrgK8tk4Ehg9El7bTGOVX4cLY=";
+    hash = "sha256-oL4MahP/Ilra5Q4b+UmL8Xlpyv+kdZEFyWqmFq63NXo=";
   };
 
   build-system = [ hatchling ];
@@ -51,6 +52,7 @@ buildPythonPackage (finalAttrs: {
 
   preCheck = ''
     redisTestPort=6379
+    export TZDIR=${pkgs.tzdata}/share/zoneinfo
   '';
 
   __darwinAllowLocalNetworking = true;
