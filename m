From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] emacs-anzu: 0.52 -> 0.52
Date: Sat, 24 Sep 2016 00:35:34 +0000
Message-ID: <18907.patch.aadf98d07a1d@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/aadf98d07a1de79160086da474b179bf50b821a9
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a06031cd7a74..1b08180ecf15 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,26 +151,6 @@ let
     };
   };
 
-  anzu = melpaBuild rec {
-    pname = "anzu";
-    version = "0.52";
-    src = fetchFromGitHub {
-      owner = "syohex";
-      repo  = "emacs-anzu";
-      rev = "f41db6225d8fb983324765aa42c94d3ee379a49f";
-      sha256 = "1mn20swasrl8kr557r1850vr1q0gcnwlxxafnc6lq5g01kjfcdxd";
-    };
-    meta = {
-      description = "Show number of matches in Emacs mode-line while searching";
-      longDescription = ''
-        anzu.el is an Emacs port of anzu.vim. anzu.el provides a minor
-        mode which displays current match and total matches information
-        in the mode-line in various search mode.
-      '';
-      license = gpl3Plus;
-    };
-  };
-
   apel = melpaBuild rec {
     pname = "apel";
     version = "10.8";
