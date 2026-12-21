From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.kicad-python: 0.5.0 -> 0.9.3
Date: Mon, 21 Dec 2026 22:05:18 +0000
Message-ID: <605735.patch.710f4850e6fc@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/710f4850e6fc6a645ce9b8fa9fdd38d0b54ca9f4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220518.9roEZCRYI89KHtD-5LFLWjihVYBFCfRu2iYLmomwEL8@z>

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/development/python-modules/kicad-python/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kicad-python/default.nix b/pkgs/development/python-modules/kicad-python/default.nix
index 7ff7938917c2..cdce310ed0aa 100644
--- a/pkgs/development/python-modules/kicad-python/default.nix
+++ b/pkgs/development/python-modules/kicad-python/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   protoletariat,
   mypy-protobuf_3_6,
+  jsonschema,
   pkgs,
   protobuf,
   pynng,
@@ -12,17 +13,18 @@
   gitMinimal,
   pythonOlder,
   typing-extensions,
+  zstandard,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "kicad-python";
-  version = "0.5.0";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "kicad/code";
     repo = "kicad-python";
     tag = finalAttrs.version;
-    hash = "sha256-FIWTYBUauq4yUdnijjPgxaXynh/U03ppnLU8YVkKYHw=";
+    hash = "sha256-CwC2zXa5bx7lp+LAo7gDoj9xJWQ7mOC7bqelf9pU91k=";
     fetchSubmodules = true;
   };
 
@@ -32,8 +34,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    jsonschema
     protobuf
     pynng
+    zstandard
   ]
   ++ (lib.optional (pythonOlder "3.13") typing-extensions);
 
