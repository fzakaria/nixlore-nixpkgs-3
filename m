From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixosTests.gnome3{xorg}: add gnome3 maintainers
Date: Tue, 06 Aug 2019 22:39:29 +0000
Message-ID: <66236.patch.9d0996ff11bc@nixpkgs.nixlore.dev>
In-Reply-To: <66236@nixpkgs.nixlore.dev>
References: <66236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66236/commits/9d0996ff11bc34d62862c80e4813ed91e2a79620
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome3-xorg.nix | 2 +-
 nixos/tests/gnome3.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gnome3-xorg.nix b/nixos/tests/gnome3-xorg.nix
index ae34b6d22b05..f12361da0372 100644
--- a/nixos/tests/gnome3-xorg.nix
+++ b/nixos/tests/gnome3-xorg.nix
@@ -1,7 +1,7 @@
 import ./make-test.nix ({ pkgs, ...} : {
   name = "gnome3-xorg";
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ domenkozar eelco lethalman ];
+    maintainers = pkgs.gnome3.maintainers;
   };
 
   machine =
diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
index da95105aeab5..b6fe602a7327 100644
--- a/nixos/tests/gnome3.nix
+++ b/nixos/tests/gnome3.nix
@@ -1,7 +1,7 @@
 import ./make-test.nix ({ pkgs, ...} : {
   name = "gnome3";
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ lethalman ];
+    maintainers = pkgs.gnome3.maintainers;
   };
 
   machine =
