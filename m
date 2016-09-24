From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] emacs-semi: 20150223 -> 20160816.239
Date: Sat, 24 Sep 2016 00:36:43 +0000
Message-ID: <18907.patch.02d6b584b414@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/02d6b584b414e8f3fd96e8764f87b5c0988e97bb
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c42095381070..f4dc739fb86b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,22 +311,6 @@ let
     inherit lib;
   };
 
-  semi = melpaBuild rec {
-    pname = "semi";
-    version = "1.14.7"; # 20150203
-    src = fetchFromGitHub {
-      owner  = "wanderlust";
-      repo   = pname;
-      rev    = "9976269556c5bcc021e4edf1b0e1accd39929528";
-      sha256 = "1g1xg57pz4msd3f998af5gq28qhmvi410faygzspra6y6ygaka68";
-    };
-    packageRequires = [ apel flim ];
-    meta = {
-      description = "MIME library for Emacs";
-      license = gpl3Plus; # probably
-    };
-  };
-
   shorten = melpaBuild rec {
     pname   = "shorten";
     version = circe.version;
