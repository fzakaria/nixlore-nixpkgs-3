From: "Averell Dalton" <averell+nixpkgs@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-tensorboard: fix build
Date: Tue, 10 Sep 2019 19:29:33 +0000
Message-ID: <68447.patch.ee92b6a6cd90@nixpkgs.nixlore.dev>
In-Reply-To: <68447@nixpkgs.nixlore.dev>
References: <68447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68447/commits/ee92b6a6cd9012a166b68989759c466db1bcc8f8
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-tensorboard/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
index fa1759119c9e..b254f6feeacb 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
@@ -1,4 +1,5 @@
 { stdenv, lib, fetchPypi, buildPythonPackage, isPy3k
+, wheel
 , numpy
 , werkzeug
 , protobuf
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   }));
 
   propagatedBuildInputs = [
+    wheel
     numpy
     werkzeug
     protobuf
