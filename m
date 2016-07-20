From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] perlPackages.X11XCB: 0.14 > 0.16
Date: Wed, 20 Jul 2016 18:54:09 +0000
Message-ID: <17128.patch.61dfb4affe81@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/61dfb4affe812140df7d2d43b44cad488df0efdc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes compilation after libxcb upgrade
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index db1405ff8a8b..e9e0f6172123 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13981,10 +13981,10 @@ let self = _self // overrides; _self = with self; {
   };
 
   X11XCB = buildPerlPackage rec {
-    name = "X11-XCB-0.14";
+    name = "X11-XCB-0.16";
     src = fetchurl {
       url = "mirror://cpan/authors/id/M/MS/MSTPLBG/${name}.tar.gz";
-      sha256 = "11ff0a4nqbdj68mxdvyqdqvi573ha10vy67wpi7mklpxvlm011bn";
+      sha256 = "14mnvr1001py2z1n43l18yaw0plwvjg5pcsyc7k81sa0amw8ahzw";
     };
     AUTOMATED_TESTING = false;
     buildInputs = [
