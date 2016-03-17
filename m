From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/44] Reformat pkgsWithOverrides to later facilitate the identitication with the extend functions.
Date: Thu, 17 Mar 2016 21:35:56 +0000
Message-ID: <14000.patch.a543a57ab575@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/a543a57ab5758d174e6351938a73583091517273
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 119870908064..769cae55406d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -113,13 +113,13 @@ let
   # function is very expensive!
   pkgsWithOverrides = overrider:
     let
-      overrides = super: overrider pkgs super // stdenvOverrides super;
-
       # The un-overriden packages, passed to `overrider'.
-      pkgs_ = pkgsFun pkgs;
+      pkgs_6 = pkgsFun pkgs;
+
+      pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
 
       # The overriden, final packages.
-      pkgs = pkgs_ // overrides pkgs_;
+      pkgs =   pkgs_7 // stdenvOverrides pkgs_6;
     in pkgs;
 
   # The package compositions.  Yes, this isn't properly indented.
