From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.tweepy: migrate to finalAttrs
Date: Thu, 31 Dec 2026 16:12:42 +0000
Message-ID: <609884.patch.c7b691630497@nixpkgs.nixlore.dev>
In-Reply-To: <609884@nixpkgs.nixlore.dev>
References: <609884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609884/commits/c7b691630497d934c67d5105c15e78e23f826d3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231161242.bzzzMdGOxYNY9-TpX4V68WE7s8Rb2Q9gOkKmrhzRxEo@z>

---
 pkgs/development/python-modules/tweepy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tweepy/default.nix b/pkgs/development/python-modules/tweepy/default.nix
index ec0dc850dd08..99beea17e990 100644
--- a/pkgs/development/python-modules/tweepy/default.nix
+++ b/pkgs/development/python-modules/tweepy/default.nix
@@ -12,7 +12,7 @@
   vcrpy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tweepy";
   version = "4.17.0";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tweepy";
     repo = "tweepy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Jr/62vXxBIiZGQeM5bbqnHDP9GCxrbJmCF2oiYglLbE=";
   };
 
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     pytestCheckHook
     vcrpy
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "tweepy" ];
 
@@ -73,8 +73,8 @@ buildPythonPackage rec {
   meta = {
     description = "Twitter library for Python";
     homepage = "https://github.com/tweepy/tweepy";
-    changelog = "https://github.com/tweepy/tweepy/releases/tag/v${version}";
+    changelog = "https://github.com/tweepy/tweepy/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ marius851000 ];
   };
-}
+})
