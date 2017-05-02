From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bfg-repo-cleaner: alias from gitAndTools
Date: Tue, 02 May 2017 00:50:04 +0000
Message-ID: <25420.patch.26ab99d9efa7@nixpkgs.nixlore.dev>
In-Reply-To: <25420@nixpkgs.nixlore.dev>
References: <25420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25420/commits/26ab99d9efa767232bd585514d19a2b860839cc8
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29d3162b1721..1ac27d8de531 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1117,9 +1117,7 @@ with pkgs;
     pythonPackages = python2Packages;
   };
 
-  bfg-repo-cleaner = callPackage ../applications/version-management/git-and-tools/bfg-repo-cleaner {};
-
-  bfg = bfg-repo-cleaner;
+  bfg-repo-cleaner = gitAndTools.bfg-repo-cleaner;
 
   bgs = callPackage ../tools/X11/bgs { };
 
