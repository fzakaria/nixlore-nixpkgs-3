From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amazonGlacierCmdInterface: disable build on pypy
Date: Wed, 11 Feb 2015 02:44:51 +0000
Message-ID: <6295.patch.7dbe9df2134f@nixpkgs.nixlore.dev>
In-Reply-To: <6295@nixpkgs.nixlore.dev>
References: <6295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6295/commits/7dbe9df2134f4b026988e1774792475429f72244
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix b/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix
index 4474392a984b..2684c0f0343a 100644
--- a/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix
+++ b/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, fetchFromGitHub, buildPythonPackage, pythonPackages }:
+{ stdenv, fetchFromGitHub, buildPythonPackage, pythonPackages, python }:
 
 buildPythonPackage rec {
-  name    = "amazon-glacier-cmd-interface-${version}";
-  version = "2014-01-30";
+  name     = "amazon-glacier-cmd-interface-${version}";
+  version  = "2014-01-30";
+  disabled = python.executable == "pypy"; # will not build for pypy
 
   src = fetchFromGitHub {
     owner  = "uskudnik";
