From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.charset-normalizer: fix darwin build
Date: Fri, 01 Jan 2027 01:19:22 +0000
Message-ID: <610013.patch.88098a96d87c@nixpkgs.nixlore.dev>
In-Reply-To: <610013@nixpkgs.nixlore.dev>
References: <610013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610013/commits/88098a96d87ce6ea04265d80e90ff0e8a82ad556
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://hydra.nixos.org/build/359737803/step/1/log
> error: tool 'llvm-profdata' not found
---
 pkgs/development/python-modules/charset-normalizer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 5ead85977102..5cab4838d470 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -7,6 +7,7 @@
   pytestCheckHook,
   requests,
   setuptools,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -32,6 +33,8 @@ buildPythonPackage (finalAttrs: {
 
   env.CHARSET_NORMALIZER_USE_CYTHON = "1";
 
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ stdenv.cc.cc.libllvm ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "charset_normalizer" ];
