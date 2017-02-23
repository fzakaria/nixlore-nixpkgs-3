From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R/generate-shell: Use R from current tree, fix missing wget dep.
Date: Thu, 23 Feb 2017 13:49:16 +0000
Message-ID: <23104.patch.2f303bc10e9a@nixpkgs.nixlore.dev>
In-Reply-To: <23104@nixpkgs.nixlore.dev>
References: <23104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23104/commits/2f303bc10e9a499c1f4839a9e0d9c495db804cab
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, the 'R' version used might be the wrong
one which changes the package lists used.

Fixes #19530.
---
 pkgs/development/r-modules/generate-shell.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
index 43c97e009c7e..126ab7422925 100644
--- a/pkgs/development/r-modules/generate-shell.nix
+++ b/pkgs/development/r-modules/generate-shell.nix
@@ -1,10 +1,11 @@
-with import <nixpkgs> {};
+with import ../../.. {};
 
 stdenv.mkDerivation {
   name = "generate-r-packages-shell";
 
   buildCommand = "exit 1";
 
+  buildInputs = [ wget ];
   nativeBuildInputs = [ 
     (rWrapper.override {
       packages = with rPackages; [
