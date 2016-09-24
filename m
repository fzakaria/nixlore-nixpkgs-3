From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] emacs-avy: 0.3.0 -> 0.4.0
Date: Sat, 24 Sep 2016 00:35:37 +0000
Message-ID: <18907.patch.260c7f506293@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/260c7f5062933ae3b5b6d8f2bee460c0abce82e3
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 67ebee30ad34..f0575c6f6d59 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,21 +151,6 @@ let
     };
   };
 
-  avy = melpaBuild rec {
-    pname   = "avy";
-    version = "0.3.0";
-    src = fetchFromGitHub {
-      owner  = "abo-abo";
-      repo   = pname;
-      rev    = version;
-      sha256 = "15xfgmsy4sqs3cmk7dwmj21g3r9dqb3fra7n7ly306bwgzh4vm8k";
-    };
-    meta = {
-      description = "Advanced cursor movement for Emacs that uses decision-trees for navigation";
-      license = gpl3Plus;
-    };
-  };
-
   bind-key = melpaBuild {
     pname   = "bind-key";
     version = "20150321";
