From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git: use default texinfo
Date: Sat, 08 Sep 2018 23:11:07 +0000
Message-ID: <46404.patch.7705c76c49cf@nixpkgs.nixlore.dev>
In-Reply-To: <46404@nixpkgs.nixlore.dev>
References: <46404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46404/commits/7705c76c49cf2958e56dc3293ea1fc5dd9aabfbf
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-and-tools/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 2093c86b050c..10c3d3391d60 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -4,7 +4,6 @@
 args @ {config, lib, pkgs}: with args; with pkgs;
 let
   gitBase = callPackage ./git {
-    texinfo = texinfo5;
     svnSupport = false;         # for git-svn support
     guiSupport = false;         # requires tcl/tk
     sendEmailSupport = false;   # requires plenty of perl libraries
