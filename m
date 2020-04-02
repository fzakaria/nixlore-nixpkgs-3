From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pytest-pylint: disable for python2
Date: Thu, 02 Apr 2020 00:44:04 +0000
Message-ID: <84063.patch.6998c6ea31e2@nixpkgs.nixlore.dev>
In-Reply-To: <84063@nixpkgs.nixlore.dev>
References: <84063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84063/commits/6998c6ea31e2ba03a41e0c898c48c11c75d45f5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-pylint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-pylint/default.nix b/pkgs/development/python-modules/pytest-pylint/default.nix
index 4038af6573a4..40ab69c5735d 100644
--- a/pkgs/development/python-modules/pytest-pylint/default.nix
+++ b/pkgs/development/python-modules/pytest-pylint/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , pytest
 , pylint
 , six
@@ -10,6 +11,7 @@
 buildPythonPackage rec {
   pname = "pytest-pylint";
   version = "0.15.1";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
