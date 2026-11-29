From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.glocaltokens: use finalAttrs pattern
Date: Sun, 29 Nov 2026 07:37:38 +0000
Message-ID: <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
In-Reply-To: <594930@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930/commits/01fc2f5db7472deb5afc79f905ab1bcbf4e57d31
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glocaltokens/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
index dec5eaa5d688..8dbb690c44a6 100644
--- a/pkgs/development/python-modules/glocaltokens/default.nix
+++ b/pkgs/development/python-modules/glocaltokens/default.nix
@@ -21,7 +21,7 @@
   trustme,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "glocaltokens";
   version = "2.0.0";
   pyproject = true;
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "leikoilja";
     repo = "glocaltokens";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-u8ebqiafuf+4xq4GyMpvcH6yAEE8Ui/gmgrQ6TzpEd0=";
   };
 
@@ -67,10 +67,10 @@ buildPythonPackage rec {
   meta = {
     description = "Library to extract google home devices local authentication tokens from google servers";
     homepage = "https://github.com/leikoilja/glocaltokens";
-    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${src.tag}";
+    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hensoko
     ];
   };
-}
+})
