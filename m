From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] libbsd, libtiger: fix meta evaluation
Date: Fri, 20 Apr 2018 11:50:46 +0000
Message-ID: <39230.patch.ac355040656d@nixpkgs.nixlore.dev>
In-Reply-To: <39230@nixpkgs.nixlore.dev>
References: <39230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39230/commits/ac355040656de04f59406ba2380a96f4124ebdad
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we'll one day transition to forced automatic checks of some
basic things before pushing/merging.

(cherry picked from commit f80a55ca37a6130784587bebb8f55718a62f3e69)
---
 pkgs/development/libraries/libbsd/default.nix   | 2 +-
 pkgs/development/libraries/libtiger/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libbsd/default.nix b/pkgs/development/libraries/libbsd/default.nix
index e99c0771354c..71068d0a90e5 100644
--- a/pkgs/development/libraries/libbsd/default.nix
+++ b/pkgs/development/libraries/libbsd/default.nix
@@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
     homepage = https://libbsd.freedesktop.org/;
     license = licenses.bsd3;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainer; [ matthewbauer ];
+    maintainers = with maintainers; [ matthewbauer ];
   };
 }
diff --git a/pkgs/development/libraries/libtiger/default.nix b/pkgs/development/libraries/libtiger/default.nix
index be1c72650e55..722e39754877 100644
--- a/pkgs/development/libraries/libtiger/default.nix
+++ b/pkgs/development/libraries/libtiger/default.nix
@@ -16,6 +16,6 @@ stdenv.mkDerivation rec {
     homepage = http://code.google.com/p/libtiger/;
     description = "A rendering library for Kate streams using Pango and Cairo";
     platforms = lib.platforms.unix;
-    maintainers = with lib; [ matthewbauer ];
+    maintainers = with lib.maintainers; [ matthewbauer ];
   };
 }
