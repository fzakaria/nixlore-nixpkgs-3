From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Maybe don't actually need Python 2.6 for cudatoolkit?
Date: Fri, 10 Jul 2015 05:10:23 +0000
Message-ID: <8733.patch.937e0f1d973a@nixpkgs.nixlore.dev>
In-Reply-To: <8733@nixpkgs.nixlore.dev>
References: <8733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8733/commits/937e0f1d973a04f2a02259060875a173f0c7e11e
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71131e6ed02b..6fb9712bb48a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1176,22 +1176,18 @@ let
 
   cudatoolkit5 = import ../development/compilers/cudatoolkit/5.5.nix {
     inherit callPackage;
-    python = python26;
   };
 
   cudatoolkit6 = import ../development/compilers/cudatoolkit/6.0.nix {
     inherit callPackage;
-    python = python26;
   };
 
   cudatoolkit65 = import ../development/compilers/cudatoolkit/6.5.nix {
     inherit callPackage;
-    python = python26;
   };
 
   cudatoolkit7 = import ../development/compilers/cudatoolkit/7.0.nix {
     inherit callPackage;
-    python = python26;
   };
 
   cudatoolkit = cudatoolkit5;
