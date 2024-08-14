From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.args: drop
Date: Wed, 14 Aug 2024 04:17:55 +0000
Message-ID: <334535.patch.406743ded01d@nixpkgs.nixlore.dev>
In-Reply-To: <334535@nixpkgs.nixlore.dev>
References: <334535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334535/commits/406743ded01d0679ed62d0721b2af5a424d0cfd2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/args/default.nix           | 22 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/args/default.nix

diff --git a/pkgs/development/python-modules/args/default.nix b/pkgs/development/python-modules/args/default.nix
deleted file mode 100644
index 8a4c132ecac9..000000000000
--- a/pkgs/development/python-modules/args/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "args";
-  version = "0.1.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-p4W42DdiXpthw5EIUy2VuFJ0rNZ5aTtx67UVaEj8+BQ=";
-  };
-
-  meta = {
-    description = "Command Arguments for Humans";
-    homepage = "https://github.com/kennethreitz/args";
-    license = lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b58d06d1be6b..470c5ec21f04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1363,8 +1363,6 @@ self: super: with self; {
 
   argparse-manpage = callPackage ../development/python-modules/argparse-manpage { };
 
-  args = callPackage ../development/python-modules/args { };
-
   aria2p = callPackage ../development/python-modules/aria2p { };
 
   ariadne = callPackage ../development/python-modules/ariadne { };
