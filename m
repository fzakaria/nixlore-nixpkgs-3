From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioapcaccess: migrate to finalAttrs
Date: Thu, 17 Dec 2026 08:25:28 +0000
Message-ID: <603572.patch.f2e3bc705933@nixpkgs.nixlore.dev>
In-Reply-To: <603572@nixpkgs.nixlore.dev>
References: <603572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603572/commits/f2e3bc705933de3ecae9605dbbff4bba1efa6fbd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioapcaccess/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioapcaccess/default.nix b/pkgs/development/python-modules/aioapcaccess/default.nix
index a99ea69f7ed2..b2f680950f31 100644
--- a/pkgs/development/python-modules/aioapcaccess/default.nix
+++ b/pkgs/development/python-modules/aioapcaccess/default.nix
@@ -8,7 +8,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aioapcaccess";
   version = "1.1.1";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "yuxincs";
     repo = "aioapcaccess";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RsoqRwKwekptal9BSYbwBoNTeDrqANNRBYiqRgu+HUs=";
   };
 
@@ -35,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for working with apcaccess";
     homepage = "https://github.com/yuxincs/aioapcaccess";
-    changelog = "https://github.com/yuxincs/aioapcaccess/releases/tag/${src.tag}";
+    changelog = "https://github.com/yuxincs/aioapcaccess/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
