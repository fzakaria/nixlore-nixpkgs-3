From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libagent: 0.9.1 -> 0.9.2
Date: Wed, 27 Sep 2017 04:12:54 +0000
Message-ID: <29831.patch.0d9cfc5a12b8@nixpkgs.nixlore.dev>
In-Reply-To: <29831@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831/commits/0d9cfc5a12b8c67814411f436c8840cb5085bab3
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libagent/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
index 5318142fe706..77188cfcc9c5 100644
--- a/pkgs/development/python-modules/libagent/default.nix
+++ b/pkgs/development/python-modules/libagent/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchPypi, buildPythonPackage, ed25519, ecdsa
-, semver, keepkey, trezor, mnemonic, ledgerblue
+, semver, keepkey, trezor, mnemonic, ledgerblue, unidecode
 }:
 
 buildPythonPackage rec {
@@ -9,12 +9,12 @@ buildPythonPackage rec {
 
   src = fetchPypi{
     inherit pname version;
-    sha256 = "d6c6dccc0a7693fc966f5962604a69a800e044ac5add3dd030c34cfd4d64311f";
+    sha256 = "07rici6zsk636383vpasmi2f0058d5560qjrdybgr4vn1b6drinn";
   };
 
   buildInputs = [
     ed25519 ecdsa semver keepkey
-    trezor mnemonic ledgerblue
+    trezor mnemonic ledgerblue unidecode
   ];
 
   meta = with stdenv.lib; {
