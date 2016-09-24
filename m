From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] emacs-highlight-indentation: 0.7.0 -> 0.7.0
Date: Sat, 24 Sep 2016 00:36:16 +0000
Message-ID: <18907.patch.7d5825bd3efe@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/7d5825bd3efefcc910d0dbd6e039c8ef6e2a51fd
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 24 ------------------------
 1 file changed, 24 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index be85ffa77ab7..be960a0e9e12 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,30 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  highlight-indentation = melpaBuild rec {
-    pname = "highlight-indentation";
-    version = "0.7.0";
-    src = fetchFromGitHub {
-      owner = "antonj";
-      repo = "Highlight-Indentation-for-Emacs";
-      rev = "v${version}";
-      sha256 = "00l54k75qk24a0znzl4ij3s3nrnr2wy9ha3za8apphzlm98m907k";
-    };
-    meta = {
-      description = "Minor modes to highlight indentation guides in emacs";
-      longDescription = ''
-        Provides two minor modes highlight-indentation-mode and
-        highlight-indentation-current-column-mode
-
-        - highlight-indentation-mode displays guidelines indentation
-        (space indentation only).
-        - highlight-indentation-current-column-mode displays guidelines for the
-        current-point indentation (space indentation only).
-      '';
-      license = gpl2Plus;
-    };
-  };
-
   hydra = melpaBuild rec {
     pname   = "hydra";
     version = "0.13.3";
