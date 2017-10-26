From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python.pkgs.libagent: enable tests
Date: Thu, 26 Oct 2017 21:02:30 +0000
Message-ID: <30839.patch.05f9a3661253@nixpkgs.nixlore.dev>
In-Reply-To: <30839@nixpkgs.nixlore.dev>
References: <30839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30839/commits/05f9a3661253c657b156cd3459e99b7c27807829
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libagent/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
index 84c0a613854e..fe12f5ffb197 100644
--- a/pkgs/development/python-modules/libagent/default.nix
+++ b/pkgs/development/python-modules/libagent/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchPypi, buildPythonPackage, ed25519, ecdsa
-, semver, keepkey, trezor, mnemonic, ledgerblue, unidecode
+, semver, keepkey, trezor, mnemonic, ledgerblue, unidecode, mock, pytest
 }:
 
 buildPythonPackage rec {
@@ -17,9 +17,13 @@ buildPythonPackage rec {
     trezor mnemonic ledgerblue
   ];
 
-  propagatedBuildInputs = [
-    unidecode
-  ];
+  propagatedBuildInputs = [ unidecode ];
+
+  checkInputs = [ mock pytest ];
+
+  checkPhase = ''
+    py.test libagent/tests
+  '';
 
   meta = with stdenv.lib; {
     description = "Using hardware wallets as SSH/GPG agent";
