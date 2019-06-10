From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lvm2: 2.03.01 -> 2.03.03
Date: Mon, 10 Jun 2019 11:23:22 +0000
Message-ID: <62942.patch.f4de98fdec29@nixpkgs.nixlore.dev>
In-Reply-To: <62942@nixpkgs.nixlore.dev>
References: <62942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62942/commits/f4de98fdec29ae2afbb968bd6b0ccd79b3496f92
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps pre-release? Here are notes anyway:

https://sourceware.org/git/?p=lvm2.git;a=tag;h=refs/tags/v2_03_03
https://sourceware.org/git/?p=lvm2.git;a=tag;h=refs/tags/v2_03_02
---
 pkgs/os-specific/linux/lvm2/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 469096d014d7..5e7727093cbd 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -2,17 +2,14 @@
 , thin-provisioning-tools, libaio
 , enable_dmeventd ? false }:
 
-let
-  version = "2.03.01";
-in
-
-stdenv.mkDerivation {
-  name = "lvm2-${version}";
+stdenv.mkDerivation rec {
+  pname = "lvm2";
+  version = "2.03.03";
 
   src = fetchgit {
     url = "git://sourceware.org/git/lvm2.git";
     rev = "v${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "0jlaswf1srdxiqpgpp97j950ddjds8z0kr4pbwmal2za2blrgvbl";
+    sha256 = "1ly8axih5yn76j787mhfg6hinxfsjgy40c20lm506c215612jgbs";
   };
 
   configureFlags = [
