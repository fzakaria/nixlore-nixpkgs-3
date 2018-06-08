From: "Sander Hollaar" <git@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 18.03-cups-not-found - "error: cannot download cups-2.2.6-source.tar.gz from any mirror"
Date: Fri, 08 Jun 2018 15:29:50 +0000
Message-ID: <41709.patch.3f497c16ff73@nixpkgs.nixlore.dev>
In-Reply-To: <41709@nixpkgs.nixlore.dev>
References: <41709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41709/commits/3f497c16ff73e9722c3e10db6620c69189e88aca
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index feeb73a27e90..7b8c8627a51f 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -9,13 +9,13 @@
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "cups-${version}";
-  version = "2.2.6";
+  version = "2.3b5";
 
   passthru = { inherit version; };
 
   src = fetchurl {
-    url = "https://github.com/apple/cups/releases/download/v${version}/cups-${version}-source.tar.gz";
-    sha256 = "16qn41b84xz6khrr2pa2wdwlqxr29rrrkjfi618gbgdkq9w5ff20";
+    url = "https://github.com/apple/cups/releases/download/v2.3b5/cups-${version}-source.tar.gz";
+    sha256 = "1mf2m9myy5vny9bv9aiaw37alm12rjb0889px86ncav8qb9z6ihm";
   };
 
   outputs = [ "out" "lib" "dev" "man" ];
