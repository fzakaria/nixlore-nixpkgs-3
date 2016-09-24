From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] emacs-ido-ubiquitous: 2.17 -> 3.14
Date: Sat, 24 Sep 2016 00:36:19 +0000
Message-ID: <18907.patch.4ad3d0e16690@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/4ad3d0e1669009648f42aeb341d4961c72a39162
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index eb75509f7728..c63101124fa5 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  ido-ubiquitous = melpaBuild rec {
-    pname   = "ido-ubiquitous";
-    version = "2.17";
-    src = fetchFromGitHub {
-      owner  = "DarwinAwardWinner";
-      repo   = pname;
-      rev    = "323e4cddc05d5a4546c1b64132b2b1e9f8896452";
-      sha256 = "0wdjz3cqzrxhrk68g5gyvc9j2rb6f4yw00xbjgw9ldwlhmkwy5ja";
-    };
-    meta = {
-      description = "Does what you expected ido-everywhere should do in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   idris-mode = melpaBuild rec {
     pname   = "idris-mode";
     version = "0.9.19";
