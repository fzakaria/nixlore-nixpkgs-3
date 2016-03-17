From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/44] Within applyGlobalOverrides, alias pkgsFun calls.
Date: Thu, 17 Mar 2016 21:35:54 +0000
Message-ID: <14000.patch.32e96bbb8b05@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/32e96bbb8b05bbc5aecaf4a8edec9a20e150d8cd
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 614978b011d7..778ce916d12b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -113,13 +113,13 @@ let
   # function is very expensive!
   applyGlobalOverrides = overrider:
     let
-      overrides = overrider pkgs pkgsOrig // stdenvOverrides pkgsOrig;
+      overrides = super: overrider pkgs super // stdenvOverrides super;
 
       # The un-overriden packages, passed to `overrider'.
-      pkgsOrig = pkgsFun pkgs;
+      pkgs_ = pkgsFun pkgs;
 
       # The overriden, final packages.
-      pkgs = pkgsFun pkgs // overrides;
+      pkgs = pkgs_ // overrides pkgs_;
     in pkgs;
 
   # The package compositions.  Yes, this isn't properly indented.
