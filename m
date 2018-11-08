From: "Kai Wohlfahrt" <kai@prodo.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytorch: disable distributed tests
Date: Thu, 08 Nov 2018 12:47:03 +0000
Message-ID: <49902.patch.4d8cf0b84e1e@nixpkgs.nixlore.dev>
In-Reply-To: <49902@nixpkgs.nixlore.dev>
References: <49902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49902/commits/4d8cf0b84e1e87a7f19e3f18649f2bfeaf46ca0c
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fail with sandboxing
---
 pkgs/development/python-modules/pytorch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 7d56f1990a52..b0ae9ef0cf55 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -72,7 +72,7 @@ in buildPythonPackage rec {
   ] ++ lib.optional (pythonOlder "3.5") typing;
 
   checkPhase = ''
-    ${cudaStubEnv}python test/run_test.py --exclude dataloader sparse torch utils
+    ${cudaStubEnv}python test/run_test.py --exclude dataloader sparse torch utils distributed
   '';
 
   meta = {
