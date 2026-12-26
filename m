From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.httpx2: remove passthru.tests
Date: Sat, 26 Dec 2026 03:15:13 +0000
Message-ID: <607487.patch.9b54df587a54@nixpkgs.nixlore.dev>
In-Reply-To: <607487@nixpkgs.nixlore.dev>
References: <607487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607487/commits/9b54df587a54a29090a6f86d587f404d96017c9c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx2/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
index 811990cf3423..53e421ab04eb 100644
--- a/pkgs/development/python-modules/httpx2/default.nix
+++ b/pkgs/development/python-modules/httpx2/default.nix
@@ -122,10 +122,6 @@ buildPythonPackage (finalAttrs: {
     "test_keepalive_ping"
   ];
 
-  passthru.tests = {
-    inherit httpx2;
-  };
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
