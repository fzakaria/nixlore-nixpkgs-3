From: "Bo Bakker" <bobakk3r@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added maintainer info
Date: Sun, 12 Mar 2017 00:32:32 +0000
Message-ID: <23772.patch.8c495279db07@nixpkgs.nixlore.dev>
In-Reply-To: <23772@nixpkgs.nixlore.dev>
References: <23772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23772/commits/8c495279db07b9bd920d417aff5c138cb7b64f0f
X-GitHub-Login: bobakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        | 1 +
 pkgs/development/libraries/caf/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix            | 2 +-
 3 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index dd257a495023..e7b8ff7bf101 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -71,6 +71,7 @@
   bjg = "Brian Gough <bjg@gnu.org>";
   bjornfor = "Bjørn Forsman <bjorn.forsman@gmail.com>";
   bluescreen303 = "Mathijs Kwik <mathijs@bluescreen303.nl>";
+  bobakker = "Bo Bakker <bobakk3r@gmail.com>";
   bobvanderlinden = "Bob van der Linden <bobvanderlinden@gmail.com>";
   bodil = "Bodil Stokke <nix@bodil.org>";
   boothead = "Ben Ford <ben@perurbis.com>";
diff --git a/pkgs/development/libraries/caf/default.nix b/pkgs/development/libraries/caf/default.nix
index c5070486f666..4c2bd13fd577 100644
--- a/pkgs/development/libraries/caf/default.nix
+++ b/pkgs/development/libraries/caf/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     description = "An open source implementation of the actor model in C++";
     homepage = http://actor-framework.org/;
     license = stdenv.lib.licenses.bsd3;
-    platforms = stdenv.lib.platforms.all;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ bobakker ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f19bcd6c3438..cdffb304a44b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7057,7 +7057,7 @@ with pkgs;
 
   certbot = callPackage ../tools/admin/certbot { };
 
-  caf = callPackage ../development/libraries/caf { };
+  caf = callPackage ../development/libraries/caf {};
 
   cgal = callPackage ../development/libraries/CGAL {};
 
