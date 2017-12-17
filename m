From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] fixup! [WIP] papis: init at 0.5.0
Date: Sun, 17 Dec 2017 14:34:55 +0000
Message-ID: <32760.patch.1192fd7c776a@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/1192fd7c776a40fe93fd9e747b0925d6288eaa65
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/papis/default.nix | 2 +-
 pkgs/top-level/all-packages.nix            | 2 ++
 pkgs/top-level/python-packages.nix         | 2 --
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/papis/default.nix b/pkgs/applications/office/papis/default.nix
index fb9de30719e7..bdb1e1884060 100644
--- a/pkgs/applications/office/papis/default.nix
+++ b/pkgs/applications/office/papis/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub, python3Packages }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   name = "papis-${version}";
   version = "v0.5.0";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d818bc71d88a..a5c8b29df47b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3913,6 +3913,8 @@ with pkgs;
 
   papertrail = callPackage ../tools/text/papertrail { };
 
+  papis = callPackage ../applications/office/papis { };
+
   par2cmdline = callPackage ../tools/networking/par2cmdline { };
 
   parallel = callPackage ../tools/misc/parallel { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd9ac9c6381b..0b7bbb7ed0e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6056,8 +6056,6 @@ in {
 
   paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
 
-  papis = callPackage ../applications/office/papis { };
-
   papis-python-rofi = callPackage ../development/python-modules/papis-python-rofi { };
 
   pathspec = callPackage ../development/python-modules/pathspec { };
