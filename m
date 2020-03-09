From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages.rzmq: add pkgs.pkgconfig and patchShebangs configure
Date: Mon, 09 Mar 2020 05:26:12 +0000
Message-ID: <82127.patch.f055203010c7@nixpkgs.nixlore.dev>
In-Reply-To: <82127@nixpkgs.nixlore.dev>
References: <82127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82127/commits/f055203010c79ee09821e7292d40dcc745c8bb98
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rzmq would not build in nixos-unstable, "patchShebangs configure"
had not been added to the preConfigure phase.

Recent versions of rzmq can also make use of pkgs.pkgconfig
during the build phase.
---
 pkgs/development/r-modules/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d340f3c46365..3317b6fe691c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -339,7 +339,7 @@ let
     rtiff = [ pkgs.libtiff.dev ];
     runjags = [ pkgs.jags ];
     RVowpalWabbit = [ pkgs.zlib.dev pkgs.boost ];
-    rzmq = [ pkgs.zeromq3 ];
+    rzmq = [ pkgs.zeromq3 pkgs.pkgconfig ];
     SAVE = [ pkgs.zlib pkgs.bzip2 pkgs.icu pkgs.lzma pkgs.pcre ];
     sdcTable = [ pkgs.gmp pkgs.glpk ];
     seewave = [ pkgs.fftw.dev pkgs.libsndfile.dev ];
@@ -717,6 +717,10 @@ let
       NIX_LDFLAGS = "-lfontconfig";
     });
 
+    rzmq = old.rzmq.overrideDerivation (attrs: {
+      preConfigure = "patchShebangs configure";
+    });
+
     curl = old.curl.overrideDerivation (attrs: {
       preConfigure = "patchShebangs configure";
     });
