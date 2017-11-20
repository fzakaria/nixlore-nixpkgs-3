From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] use buildPythonApplication instead of buildPythonPackage
Date: Mon, 20 Nov 2017 22:58:29 +0000
Message-ID: <31879.patch.be0962d92f30@nixpkgs.nixlore.dev>
In-Reply-To: <31879@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879/commits/be0962d92f30ad10c5fa5a15ed47cb17e2a1b18d
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autoflake/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix                       | 2 ++
 pkgs/top-level/python-packages.nix                    | 2 --
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index 706479df142c..9522b1cf6b74 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, buildPythonPackage, fetchPypi, pyflakes }:
+{ stdenv, python3Packages }:
 
-buildPythonPackage rec {
+with python3Packages;
+buildPythonApplication rec {
   pname = "autoflake";
   version = "1.0";
   name = "${pname}-${version}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 793f3889c7ff..807a66ba9ae2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -511,6 +511,8 @@ with pkgs;
     python3Packages = python34Packages;
   };
 
+  autoflake = callPackage ../development/python-modules/autoflake { };
+
   avfs = callPackage ../tools/filesystems/avfs { };
 
   awscli = pythonPackages.callPackage ../tools/admin/awscli { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d381b7d0ab87..f5f878e6973f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -661,8 +661,6 @@ in {
     };
   };
 
-  autoflake = callPackage ../development/python-modules/autoflake { };
-
   autopep8 = callPackage ../development/python-modules/autopep8 { };
 
   av = buildPythonPackage rec {
