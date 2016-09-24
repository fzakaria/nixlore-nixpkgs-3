From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] emacs-pkg-info: 20140610 -> 0.6
Date: Sat, 24 Sep 2016 00:36:31 +0000
Message-ID: <18907.patch.94092781b764@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/94092781b76494023e501623119e1b73e0691112
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c3561feab594..14f41ec0205b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,22 +311,6 @@ let
     inherit lib;
   };
 
-  pkg-info = melpaBuild rec {
-    pname   = "pkg-info";
-    version = "20140610";
-    src = fetchFromGitHub {
-      owner  = "lunaryorn";
-      repo   = "${pname}.el";
-      rev    = "475cdeb0b8d44f9854e506c429eeb445787014ec";
-      sha256 = "0x4nz54f2shgcw3gx66d265vxwdpdirn64gzii8dpxhsi7v86n0p";
-    };
-    packageRequires = [ epl ];
-    meta = {
-      description = "Provide information about Emacs packages";
-      license = gpl3Plus;
-    };
-  };
-
   projectile = melpaBuild rec {
     pname   = "projectile";
     version = "0.13.0";
