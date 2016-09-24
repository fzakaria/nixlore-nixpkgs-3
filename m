From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] emacs-rust-mode: 20151026 -> 20160909.935
Date: Sat, 24 Sep 2016 00:36:41 +0000
Message-ID: <18907.patch.b3149b86d479@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/b3149b86d4798da7a6b9067c5861c494bb2b2f21
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9dab675edce3..efb3889a4e1b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,22 +311,6 @@ let
     inherit lib;
   };
 
-  rust-mode = melpaBuild rec {
-    pname = "rust-mode";
-    version = "20151026";
-
-    src = fetchFromGitHub {
-      owner = "rust-lang";
-      repo = pname;
-      rev = "1761a9c212cdbc46cab5377c0ce90f96e33b2fbb";
-      sha256 = "1wvjisi26lb4g5rjq80kq9jmf1r2m3isy47nwrnahfzxk886qfbq";
-      };
-    meta = {
-      description = "A major mode for editing rust code";
-      license = asl20;
-    };
-  };
-
   s = melpaBuild rec {
     pname   = "s";
     version = "20151023";
