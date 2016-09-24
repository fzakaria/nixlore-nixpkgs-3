From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] emacs-rich-minority: 0.1.1 -> 1.0.1
Date: Sat, 24 Sep 2016 00:36:40 +0000
Message-ID: <18907.patch.8d3bd801b23a@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/8d3bd801b23a58d6f87d640643e195513720fc66
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index bbeae13902b7..9dab675edce3 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,22 +311,6 @@ let
     inherit lib;
   };
 
-  rich-minority = melpaBuild rec {
-    pname   = "rich-minority";
-    version = "0.1.1";
-    src = fetchFromGitHub {
-      owner  = "Bruce-Connor";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0kvhy4mgs9llihwsb1a9n5a85xzjiyiyawxnz0axy2bvwcxnp20k";
-    };
-    packageRequires = [ dash ];
-    meta = {
-      description = "Hiding and/or highlighting the list of minor modes in the Emacs mode-line";
-      license = gpl3Plus;
-    };
-  };
-
   rust-mode = melpaBuild rec {
     pname = "rust-mode";
     version = "20151026";
