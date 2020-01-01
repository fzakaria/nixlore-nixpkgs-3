From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.browser-cookie3: refactor fix broken package use github src
Date: Wed, 01 Jan 2020 19:30:29 +0000
Message-ID: <76796.patch.bd7a1c65ebd1@nixpkgs.nixlore.dev>
In-Reply-To: <76796@nixpkgs.nixlore.dev>
References: <76796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76796/commits/bd7a1c65ebd113163cd31eaab02da809abccb498
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browser-cookie3/default.nix               | 32 +++++++++++++++----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/browser-cookie3/default.nix b/pkgs/development/python-modules/browser-cookie3/default.nix
index 13eea3e21fd4..9b996f0b62a5 100644
--- a/pkgs/development/python-modules/browser-cookie3/default.nix
+++ b/pkgs/development/python-modules/browser-cookie3/default.nix
@@ -1,16 +1,34 @@
-{ lib, fetchPypi, buildPythonPackage, isPy3k, keyring, pbkdf2, pyaes}:
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, isPy27
+, keyring
+, pbkdf2
+, pyaes
+, python-lz4
+, configparser
+}:
+
 buildPythonPackage rec {
   pname = "browser-cookie3";
   version = "0.9.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "42e73e0276083ff162080860cd039138760921a56a0f316775cecee37d444c3f";
-  };
+  disabled = isPy27;
 
-  disabled = !isPy3k;
+  src = fetchFromGitHub {
+    owner = "borisbabic";
+    repo = "browser_cookie3";
+    rev = version;
+    sha256 = "00967fw9d2zb7kzr7p0lvkhi0vswy1crznxqgq8z2pk229cn4b2s";
+  };
 
-  propagatedBuildInputs = [ keyring pbkdf2 pyaes ];
+  propagatedBuildInputs = [
+    keyring
+    pbkdf2
+    pyaes
+    python-lz4
+    configparser
+  ];
 
   # No tests implemented
   doCheck = false;
