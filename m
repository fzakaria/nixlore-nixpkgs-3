From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowmi: 0.2.3 -> 1.1.3
Date: Thu, 17 Dec 2026 08:25:40 +0000
Message-ID: <603573.patch.c6932a04eb56@nixpkgs.nixlore.dev>
In-Reply-To: <603573@nixpkgs.nixlore.dev>
References: <603573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603573/commits/c6932a04eb567b401a5095d2649258b59dece4fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cesbit/aiowmi/releases/tag/v1.1.3
---
 .../python-modules/aiowmi/default.nix          | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiowmi/default.nix b/pkgs/development/python-modules/aiowmi/default.nix
index 8fa05a5c7c69..49f4242c1d88 100644
--- a/pkgs/development/python-modules/aiowmi/default.nix
+++ b/pkgs/development/python-modules/aiowmi/default.nix
@@ -2,26 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyasn1,
   pycryptodome,
   pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiowmi";
-  version = "0.2.3";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cesbit";
     repo = "aiowmi";
-    tag = "v${version}";
-    hash = "sha256-bKxGIUxGAW1GDa5xlv9NNWr5xLTdpK5dSsym/5y9nGQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5pXMNufMdlB2FAQwsODA7S8PL/OhPFzFzpU9KB+Jtgc=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ pycryptodome ];
+  dependencies = [
+    pyasn1
+    pycryptodome
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -30,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python WMI Queries";
     homepage = "https://github.com/cesbit/aiowmi";
-    changelog = "https://github.com/cesbit/aiowmi/releases/tag/v${version}";
+    changelog = "https://github.com/cesbit/aiowmi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
