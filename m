From: "Dmitry Vyal" <dmitryvyal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pytorch tests reenabled if compiling without cuda
Date: Fri, 06 Apr 2018 21:28:38 +0000
Message-ID: <38530.patch.f1e165594363@nixpkgs.nixlore.dev>
In-Reply-To: <38530@nixpkgs.nixlore.dev>
References: <38530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38530/commits/f1e1655943638dddb825a4e4f4f34044dfd90fef
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index bea3f6502f81..1439f8e22cb6 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     ${stdenv.shell} test/run_test.sh
   '';
 
-  doCheck = false; # for some unknown reason doesn't detect cuda if run from builder user
+  doCheck = !cudaSupport; # for some unknown reason doesn't detect cuda if run from builder user
 
   meta = {
     description = "Tensors and Dynamic neural networks in Python with strong GPU acceleration.";
