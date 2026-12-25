From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.baize: use finalAttrs
Date: Fri, 25 Dec 2026 21:16:51 +0000
Message-ID: <607400.patch.e2181123cf84@nixpkgs.nixlore.dev>
In-Reply-To: <607400@nixpkgs.nixlore.dev>
References: <607400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607400/commits/e2181123cf84329aac9f646b963fbce7b99f188c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
index 22562798991a..64d98bd0a358 100644
--- a/pkgs/development/python-modules/baize/default.nix
+++ b/pkgs/development/python-modules/baize/default.nix
@@ -10,7 +10,7 @@
   starlette,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "baize";
   version = "0.24.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "abersheeran";
     repo = "baize";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7K94mrU/OrQOF0UOTeuOUmIDo7k6lzNXT6pEV4EV8w4=";
   };
 
@@ -45,4 +45,4 @@ buildPythonPackage rec {
       bot-wxt1221
     ];
   };
-}
+})
