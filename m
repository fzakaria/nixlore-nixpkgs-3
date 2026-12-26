From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: add typing-extensions to nativeCheckInputs
Date: Sat, 26 Dec 2026 17:15:15 +0000
Message-ID: <607704.patch.a86c5ffa0210@nixpkgs.nixlore.dev>
In-Reply-To: <607704@nixpkgs.nixlore.dev>
References: <607704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607704/commits/a86c5ffa02100b6a416915e750f769f62724881a
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, the required test dependency `typing-extensions` entered through
the chain httpx2 -> anyio -> typing-extensions. However, this is
fragile, for example when httpx2 is patched by the user to avoid the
anyio dependency, e.g. for Python free-threading interpreter.

It is better to declare `typing-extensions` explicitly, like the
upstream project:
https://github.com/tox-dev/turbohtml/blob/main/pyproject.toml
---
 pkgs/development/python-modules/turbohtml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 97f53c37dad2..2eda22e8b5da 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -18,6 +18,7 @@
   python-sbom,
   tenacity,
   tinycss2,
+  typing-extensions,
 }:
 
 let
@@ -75,6 +76,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     tenacity
     tinycss2
+    typing-extensions
   ];
 
   disabledTestPaths = [
