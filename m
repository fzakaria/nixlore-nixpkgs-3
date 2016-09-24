From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] emacs-epl: 20140823 -> 0.8
Date: Sat, 24 Sep 2016 00:35:49 +0000
Message-ID: <18907.patch.4a92bd850bd8@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/4a92bd850bd8d3c438d1f47efa881f0499e2f120
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a338ab855114..4bb79fe0d3e0 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -213,25 +213,6 @@ let
     };
   };
 
-  epl = melpaBuild rec {
-    pname   = "epl";
-    version = "20140823";
-    src = fetchFromGitHub {
-      owner  = "cask";
-      repo   = pname;
-      rev    = "63c78c08e345455f3d4daa844fdc551a2c18024e";
-      sha256 = "04a2aq8dj2cmy77vw142wcmnjvqdbdsp6z0psrzz2qw0b0am03li";
-    };
-    meta = {
-      description = "Emacs Package Library";
-      longDescription = ''
-        The purpose of this library is to wrap all the quirks and hassle of
-        package.el into a sane API.
-      '';
-      license = gpl3Plus;
-    };
-  };
-
   evil-god-state = melpaBuild rec {
     pname   = "evil-god-state";
     version = "20140830";
