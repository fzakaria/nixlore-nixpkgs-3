From: "Nikita Mikhailov" <nslqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-linode: add myself as maintainer, fix meta
Date: Sat, 27 Sep 2014 13:49:58 +0000
Message-ID: <4295.patch.175fb12d5927@nixpkgs.nixlore.dev>
In-Reply-To: <4295@nixpkgs.nixlore.dev>
References: <4295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4295/commits/175fb12d5927a690969c40ad5bd71ee6759a4d26
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                | 1 +
 pkgs/top-level/python-packages.nix | 5 +++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 720d72c88d52..de9bbd954905 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -91,6 +91,7 @@
   msackman = "Matthew Sackman <matthew@wellquite.org>";
   nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
   notthemessiah = "Brian Cohen <brian.cohen.88@gmail.com>";
+  nslqqq = "Nikita Mikhailov <nslqqq@gmail.com>";
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   offline = "Jaka Hudoklin <jakahudoklin@gmail.com>";
   orbitz = "Malcolm Matalka <mmatalka@gmail.com>";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 223d3d2b592e..5c0317c6f5ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4464,10 +4464,11 @@ let
 
     propagatedBuildInputs = [ requests2 ];
 
-    meta = {
+    meta = with stdenv.lib; {
       homepage = "https://github.com/ghickman/linode";
-      description = "A thin python wrapper around Linode's API.";
+      description = "A thin python wrapper around Linode's API";
       license = licenses.mit;
+      maintainers = [ maintainers.nslqqq ];
     };
   };
 
