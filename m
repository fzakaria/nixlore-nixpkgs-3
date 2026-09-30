From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] python3Packages.aiosendspin: 13.0.0 -> 14.0.0
Date: Wed, 30 Sep 2026 16:36:49 +0000
Message-ID: <568727.patch.454b3eb6cb45@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/454b3eb6cb45fb29ef433181743d12ac4cb07758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/aiosendspin/compare/13.0.0...14.0.0

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/14.0.0
---
 pkgs/development/python-modules/aiosendspin/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 8c940883ccbc..6df6df618eb3 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -15,7 +15,6 @@
   mashumaro,
   noiseprotocol,
   numpy,
-  orjson,
   pillow,
   soxr,
   zeroconf,
@@ -34,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "13.0.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-CR5zgUtcgB8gm72aw2yiLFapIYtrLzwYeJUHUZWWl80=";
+    hash = "sha256-2Y7gIzLn71drgKVz6GppbDW82BCOhH5eoZmkf/wsVzY=";
   };
 
   postPatch = ''
@@ -64,7 +63,6 @@ buildPythonPackage (finalAttrs: {
     cryptography
     mashumaro
     noiseprotocol
-    orjson
     zeroconf
   ];
 
