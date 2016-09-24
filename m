From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] emacs-evil-leader: 0.4.3 -> 0.4.3
Date: Sat, 24 Sep 2016 00:35:52 +0000
Message-ID: <18907.patch.f8a73344623f@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/f8a73344623f437877b7da4361e9fd8c61537a42
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 0f2b00911fc7..c287e320160c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -229,22 +229,6 @@ let
     };
   };
 
-  evil-leader = melpaBuild rec {
-    pname   = "evil-leader";
-    version = "0.4.3";
-    src = fetchFromGitHub {
-      owner  = "cofi";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1k2zinchs0jjllp8zkpggckyy63dkyi5yig3p46vh4w45jdzysk5";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "<leader> key for evil";
-      license = gpl3Plus;
-    };
-  };
-
   evil-mc = melpaBuild rec {
     pname   = "evil-mc";
     version = "20150117";
