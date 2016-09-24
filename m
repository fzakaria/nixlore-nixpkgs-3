From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] emacs-rainbow-delimiters: 2.1.1 -> 2.1.3
Date: Sat, 24 Sep 2016 00:36:37 +0000
Message-ID: <18907.patch.4d2c3d5e121c@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/4d2c3d5e121c5ee99b82dd6bea788eac177118eb
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 09d0d20be1a8..d09544ba2fa5 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,21 +311,6 @@ let
     inherit lib;
   };
 
-  rainbow-delimiters = melpaBuild rec {
-    pname = "rainbow-delimiters";
-    version = "2.1.1";
-    src = fetchFromGitHub {
-      owner = "Fanael";
-      repo = pname;
-      rev = version;
-      sha256 = "0gxc8j5a14bc9mp43cbcz41ipc0z1yvmypg52dnl8hadirry20gd";
-    };
-    meta = {
-      description = "Highlight delimiters with colors according to their depth";
-      license = gpl3Plus;
-    };
-  };
-
   request = melpaBuild rec {
     pname = "request";
     version = "0.2.0";
