From: "Francois-Rene Rideau" <fare@tunes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gambit: use release tarball, not git, for 4.8.9
Date: Wed, 30 May 2018 12:45:57 +0000
Message-ID: <41253.patch.381637280832@nixpkgs.nixlore.dev>
In-Reply-To: <41253@nixpkgs.nixlore.dev>
References: <41253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41253/commits/3816372808320ee2d3526f75e1a2b6164ca511d6
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gambit/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
index 0996d0c3078a..93f1d9184b4d 100644
--- a/pkgs/development/compilers/gambit/default.nix
+++ b/pkgs/development/compilers/gambit/default.nix
@@ -1,13 +1,11 @@
-{ callPackage, fetchgit }:
+{ callPackage, fetchurl }:
 
 callPackage ./build.nix {
   version = "4.8.9";
-  # TODO: for next version, prefer the unpatched tarball for the stable/default gambit.
-  git-version = "4.8.9-8-g793679bd";
+  git-version = "4.8.9";
 
-  SRC = fetchgit {
-    url = "https://github.com/feeley/gambit.git";
-    rev = "dd54a71dfc0bd09813592f1645d755867a02195d";
-    sha256 = "120kg73k39gshrwas8a3xcrxgnq1c7ww92wgy4d3mmrwy3j9nzzc";
+  SRC = fetchurl {
+    url = "http://www.iro.umontreal.ca/~gambit/download/gambit/v4.8/source/gambit-v4_8_9-devel.tgz";
+    sha256 = "1gwzz1ag9hlv266nvfq1bhwzrps3f2yghhffasjjqy8i8xwnry5p";
   };
 }
