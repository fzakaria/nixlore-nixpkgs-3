From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythpn3Packages.alarmdecoder: migrate to finalAttrs
Date: Thu, 17 Dec 2026 08:25:19 +0000
Message-ID: <603571.patch.87f1a4d3686b@nixpkgs.nixlore.dev>
In-Reply-To: <603571@nixpkgs.nixlore.dev>
References: <603571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603571/commits/87f1a4d3686b340c54dd8f177a88d08063b71b94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alarmdecoder/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/alarmdecoder/default.nix b/pkgs/development/python-modules/alarmdecoder/default.nix
index de4e7e993f33..c6310225caf8 100644
--- a/pkgs/development/python-modules/alarmdecoder/default.nix
+++ b/pkgs/development/python-modules/alarmdecoder/default.nix
@@ -11,7 +11,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "alarmdecoder";
   version = "1.14.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nutechsoftware";
     repo = "alarmdecoder";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-b0F1l5DWUbelgWNYG7B67EHK1a5Q/K00GP0qIOKIf/4=";
   };
 
@@ -53,8 +53,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python interface for the Alarm Decoder (AD2USB, AD2SERIAL and AD2PI) devices";
     homepage = "https://github.com/nutechsoftware/alarmdecoder";
-    changelog = "https://github.com/nutechsoftware/alarmdecoder/releases/tag/${src.rev}";
+    changelog = "https://github.com/nutechsoftware/alarmdecoder/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
