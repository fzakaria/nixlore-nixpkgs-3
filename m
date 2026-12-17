From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.persist-queue: migrate to finalAttrs
Date: Thu, 17 Dec 2026 19:16:02 +0000
Message-ID: <603895.patch.176bd7754ab5@nixpkgs.nixlore.dev>
In-Reply-To: <603895@nixpkgs.nixlore.dev>
References: <603895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603895/commits/176bd7754ab58b3004e22ce47f317eca4b4bece1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/persist-queue/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/persist-queue/default.nix b/pkgs/development/python-modules/persist-queue/default.nix
index d8369a542ac1..826391b61d4d 100644
--- a/pkgs/development/python-modules/persist-queue/default.nix
+++ b/pkgs/development/python-modules/persist-queue/default.nix
@@ -13,7 +13,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "persist-queue";
   version = "1.1.1";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "peter-wangxu";
     repo = "persist-queue";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Et8sn0AFD2zbBAqtEWOgh3Winoe3R7rdVmYUmnUpU64=";
   };
 
@@ -44,15 +44,15 @@ buildPythonPackage rec {
     pytest-asyncio
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "persistqueue" ];
 
   meta = {
-    changelog = "https://github.com/peter-wangxu/persist-queue/releases/tag/${src.tag}";
     description = "Thread-safe disk based persistent queue in Python";
     homepage = "https://github.com/peter-wangxu/persist-queue";
+    changelog = "https://github.com/peter-wangxu/persist-queue/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ huantian ];
   };
-}
+})
