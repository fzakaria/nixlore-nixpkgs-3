From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] emacs-idris-mode: 0.9.19 -> 0.9.19
Date: Sat, 24 Sep 2016 00:36:20 +0000
Message-ID: <18907.patch.768d01e81136@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/768d01e811368bf9d8edc8967abf2da6a0fc4f36
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c63101124fa5..eb580e9fa78e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,22 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  idris-mode = melpaBuild rec {
-    pname   = "idris-mode";
-    version = "0.9.19";
-    src = fetchFromGitHub {
-      owner  = "idris-hackers";
-      repo   = "idris-mode";
-      rev    = version;
-      sha256 = "0iwgbaq2797k1f7ql86i2pjfa67cha4s2v0mgmrd0qcgqkxsdq92";
-    };
-    packageRequires = [ prop-menu ];
-    meta = {
-      description = "Idris language support for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   lcs = melpaBuild rec {
     pname   = "lcs";
     version = circe.version;
