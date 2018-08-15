From: "Jona Stubbe" <nixos@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl: build reproducibly
Date: Wed, 15 Aug 2018 12:36:45 +0000
Message-ID: <45064.patch.4704d26db98c@nixpkgs.nixlore.dev>
In-Reply-To: <45064@nixpkgs.nixlore.dev>
References: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064/commits/4704d26db98c29eec7f9f252e2f4d209b2de5c2c
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* replace configuration time with $SOURCE_DATE_EPOCH
* set configuration user to 'nixpkgs'
* set configuration host to 'nixpkgs'
* replace uname and OS version with more reproducible values on Linux
---
 pkgs/development/interpreters/perl/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 40a70623dcb7..eb68b13453ad 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -86,7 +86,20 @@ let
 
     enableParallelBuilding = !crossCompiling;
 
-    preConfigure = optionalString (!crossCompiling) ''
+    preConfigure = ''
+      # perl includes the build date, the uname of the build system and the
+      # username of the build user in some files.
+      # We override these to make it build deterministically.
+      # Very much inspired by what Debian did for reproducibility: https://salsa.debian.org/perl-team/interpreter/perl/blob/debian-5.26/debian/config.over
+      # A ticket has been opened upstream to possibly clean some of this up: https://rt.perl.org/Public/Bug/Display.html?id=133452
+      fake_osversion=4.14.0
+      echo "myhostname='nixpkgs'" >config.over
+      ${if stdenv.hostPlatform.isLinux then ''echo "osvers='$fake_osversion'" >>config.over
+      echo "myuname='linux nixpkgs #1 smp nixos $fake_osversion $(date -d "@$SOURCE_DATE_EPOCH") gnulinux'" >>config.over
+      '' else ""}
+      echo "cf_time='$(date -d "@$SOURCE_DATE_EPOCH")'" >>config.over
+      echo "cf_by='nixpkgs'" >>config.over
+      '' + optionalString (!crossCompiling) ''
         configureFlags="$configureFlags -Dprefix=$out -Dman1dir=$out/share/man/man1 -Dman3dir=$out/share/man/man3"
       '' + optionalString (stdenv.isAarch32 || stdenv.isMips) ''
         configureFlagsArray=(-Dldflags="-lm -lrt")
@@ -96,6 +109,7 @@ let
         # We need to do this because the bootstrap doesn't have a static libpthread
         sed -i 's,\(libswanted.*\)pthread,\1,g' Configure
       '';
+    PERL_HASH_SEED="0";
 
     preBuild = optionalString (!(stdenv ? cc && stdenv.cc.nativeTools))
       ''
