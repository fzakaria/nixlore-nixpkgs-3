From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] emacs-go-mode: 20150817 -> 1.4.0
Date: Sat, 24 Sep 2016 00:36:08 +0000
Message-ID: <18907.patch.ecfadea1996a@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/ecfadea1996ae027a0b4bd564c7ecb4e6c198cad
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 3cac8f6c6072..adc688cdcde7 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  go-mode = melpaBuild rec {
-    pname = "go-mode";
-    version = "20150817";
-    src = fetchFromGitHub {
-      owner  = "dominikh";
-      repo   = "go-mode.el";
-      rev    = "5d53a13bd193653728e74102c81aa931b780c9a9";
-      sha256 = "0hvssmvzvn13j18282nsq8fclyjs0x103gj9bp6fhmzxmzl56l7g";
-    };
-    meta = {
-      description = "Go language support for Emacs";
-      license = bsd3;
-    };
-  };
-
   god-mode = melpaBuild rec {
     pname   = "god-mode";
     version = "20140811";
