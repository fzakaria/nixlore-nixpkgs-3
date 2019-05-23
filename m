From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/80] Cross-compile support for pyopenssl
Date: Thu, 23 May 2019 20:54:50 +0000
Message-ID: <61972.patch.cf91ab47503b@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/cf91ab47503beaf8239c5a3c14efbe1c4f0e3659
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/default.nix | 5 +++++
 pkgs/development/python-modules/pyopenssl/default.nix    | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 2771e74e1340..0076aa424a4b 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -18,6 +18,7 @@
 , iso8601
 , pytz
 , hypothesis
+, python
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,10 @@ buildPythonPackage rec {
   ++ stdenv.lib.optional (pythonOlder "3.3") ipaddress
   ++ stdenv.lib.optional (!isPyPy) cffi;
 
+  propagatedNativeBuildInputs = stdenv.lib.optional (!isPyPy) python.nativePython.pkgs.cffi;
+
+  catchConflicts = stdenv.buildPlatform == stdenv.hostPlatform;
+
   checkInputs = [
     pytest
     pretend
diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index d6b966b6df3c..8fa6ee83c75b 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -71,5 +71,7 @@ buildPythonPackage rec {
   buildInputs = [ openssl ];
   propagatedBuildInputs = [ cryptography pyasn1 idna ];
 
+  catchConflicts = stdenv.buildPlatform == stdenv.hostPlatform;
+
   checkInputs = [ pytest pretend flaky glibcLocales ];
 }
