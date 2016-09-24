From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] emacs-ibuffer-vc: 0.10 -> 0.10
Date: Sat, 24 Sep 2016 00:36:18 +0000
Message-ID: <18907.patch.952f4eb80cd2@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/952f4eb80cd2b80284707ecc6e3763ed99239c96
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 607fe983a702..eb75509f7728 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  ibuffer-vc = melpaBuild rec {
-    pname   = "ibuffer-vc";
-    version = "0.10";
-    src = fetchFromGitHub {
-      owner  = "purcell";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0bqdi5w120256g74k0j4jj81x804x1gcg4dxa74w3mb6fl5xlvs8";
-    };
-    meta = {
-      description = "Version control aware Emacs ibuffer mode";
-      license = gpl3Plus;
-    };
-  };
-
   ido-ubiquitous = melpaBuild rec {
     pname   = "ido-ubiquitous";
     version = "2.17";
