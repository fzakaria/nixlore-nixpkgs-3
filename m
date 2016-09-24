From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] emacs-perspective: 1.12 -> 1.12
Date: Sat, 24 Sep 2016 00:36:30 +0000
Message-ID: <18907.patch.6e8550e29f5c@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/6e8550e29f5c4864deb0cb6491572da824a30cc5
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 437cae25f2b6..c3561feab594 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,21 +311,6 @@ let
     inherit lib;
   };
 
-  perspective = melpaBuild rec {
-    pname   = "perspective";
-    version = "1.12";
-    src = fetchFromGitHub {
-      owner  = "nex3";
-      repo   = "${pname}-el";
-      rev    = version;
-      sha256 = "12c2rrhysrcl2arc6hpzv6lxbb1r3bzlvdp23hnp9sci6yc10k3q";
-    };
-    meta = {
-      description = "Tagged workspaces like in most tiling window managers, but in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   pkg-info = melpaBuild rec {
     pname   = "pkg-info";
     version = "20140610";
