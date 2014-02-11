From: "Steffen Siering" <urso@Steffens-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Build doxygen without checking for qt4 (fails on darwin).
Date: Tue, 11 Feb 2014 01:09:47 +0000
Message-ID: <1728.patch.fca0158ad449@nixpkgs.nixlore.dev>
In-Reply-To: <1728@nixpkgs.nixlore.dev>
References: <1728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1728/commits/fca0158ad449db17a0bdd0a5127c2d403aab8917
X-GitHub-Login: urso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 890432d03904..9d7e64e7a1f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3558,7 +3558,9 @@ let
     inherit python pil makeWrapper;
   };
 
-  doxygen = lowPrio (doxygen_gui.override { qt4 = null; });
+  doxygen = callPackage ../development/tools/documentation/doxygen {
+      qt4 = null;
+  };
 
   /* XXX: The LaTeX output with Doxygen 1.8.0 makes LaTeX barf.
      See <https://bugzilla.gnome.org/show_bug.cgi?id=670973>.  */
@@ -3566,7 +3568,7 @@ let
     qt4 = null;
   };
 
-  doxygen_gui = callPackage ../development/tools/documentation/doxygen { };
+  doxygen_gui = lowPrio (doxygen.override { inherit qt4; });
 
   drush = callPackage ../development/tools/misc/drush { };
 
