From: "Tim Schumacher" <tim@datenknoten.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Use fetchFromGithub
Date: Wed, 29 Nov 2017 16:15:21 +0000
Message-ID: <32175.patch.7bcf0ef59272@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175/commits/7bcf0ef5927222b30ce6b3f0e2ea6cc552172ce3
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/apt-dater/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
index 9f79d1ee5e60..d04dabd8a558 100644
--- a/pkgs/tools/package-management/apt-dater/default.nix
+++ b/pkgs/tools/package-management/apt-dater/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl
+{ stdenv, fetchFromGitHub
 , automake115x, autoconf, pkgconfig, gettext
 , vim, glib, libxml2, openssl, ncurses, popt, screen
 }:
@@ -7,9 +7,11 @@ stdenv.mkDerivation rec {
   name = "apt-dater-${version}";
   version = "1.0.3";
 
-  src = fetchurl {
-    url = "https://github.com/DE-IBH/apt-dater/archive/v${version}.tar.gz";
-    sha256 = "891b15e4dd37c7b35540811bbe444e5f2a8d79b1c04644730b99069eabf1e10f";
+  src = fetchFromGitHub {
+    owner = "DE-IBH";
+    repo = "apt-dater";
+    rev = "v1.0.3";
+    sha256 = "1flr6cm72cywmwp5h7pbmmpq057xsi9shkczyplxqaqrb2gns5fl";
   };
 
   nativeBuildInputs = [
