From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comfyui-manager: 4.2.2 -> 4.7
Date: Thu, 24 Dec 2026 00:27:53 +0000
Message-ID: <606715.patch.53d860603d17@nixpkgs.nixlore.dev>
In-Reply-To: <606715@nixpkgs.nixlore.dev>
References: <606715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606715/commits/53d860603d17fda333a69f17b4ba0a497a8dd5c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc2194f504b8538a7cd74072b4c32069a713e085)
---
 .../python-modules/comfyui-manager/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-manager/default.nix b/pkgs/development/python-modules/comfyui-manager/default.nix
index 71020dd0ee64..eb56834d1798 100644
--- a/pkgs/development/python-modules/comfyui-manager/default.nix
+++ b/pkgs/development/python-modules/comfyui-manager/default.nix
@@ -6,6 +6,8 @@
   chardet,
   gitpython,
   huggingface-hub,
+  nh3,
+  packaging,
   pygithub,
   rich,
   toml,
@@ -18,13 +20,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "comfyui-manager";
-  version = "4.2.2";
+  version = "4.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "comfyui_manager";
     inherit (finalAttrs) version;
-    hash = "sha256-7kjoOOetsHroQzLpu0+nvzZFVkNwxGz4qHBviNA0G8Y=";
+    hash = "sha256-vW8nlO62B0F3M7Wy+LzJ0sMO1IBixTscHnInnWUN4yE=";
   };
 
   build-system = [ setuptools ];
@@ -33,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     chardet
     gitpython
     huggingface-hub
+    nh3
+    packaging
     pygithub
     rich
     toml
