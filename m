From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] texinfo: turn `texinfoInteractive` into a passthru
Date: Sun, 05 Aug 2018 20:32:31 +0000
Message-ID: <44521.patch.e01fbd542740@nixpkgs.nixlore.dev>
In-Reply-To: <44521@nixpkgs.nixlore.dev>
References: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521/commits/e01fbd542740b9e19b895a39a399b3123ec27b8a
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/texinfo/common.nix | 11 ++++++++++-
 pkgs/top-level/aliases.nix                     |  1 +
 pkgs/top-level/all-packages.nix                |  3 ---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 101298cd3052..26739446cbed 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -1,9 +1,12 @@
 { version, sha256 }:
 
+let self =
 { stdenv, buildPackages, fetchurl, perl, xz
 
 # we are a dependency of gcc, this simplifies bootstraping
 , interactive ? false, ncurses, procps
+
+, callPackage
 }:
 
 with stdenv.lib;
@@ -39,6 +42,12 @@ stdenv.mkDerivation rec {
     && !stdenv.isDarwin
     && !stdenv.isSunOS; # flaky
 
+  passthru = {
+    interactive = callPackage self {
+      interactive = true;
+    };
+  };
+
   meta = {
     homepage = http://www.gnu.org/software/texinfo/;
     description = "The GNU documentation system";
@@ -63,4 +72,4 @@ stdenv.mkDerivation rec {
     '';
     branch = version;
   };
-}
+}; in self
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6799711509f3..f6c1b6155026 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -278,6 +278,7 @@ mapAliases ({
   tex-gyre-pagella-math = tex-gyre-math.pagella; # added 2018-04-03
   tex-gyre-schola-math = tex-gyre-math.schola; # added 2018-04-03
   tex-gyre-termes-math = tex-gyre-math.termes; # added 2018-04-03
+  texinfoInteractive = lib.hiPrio texinfo.interactive; # added 2018-03-25
   tftp_hpa = tftp-hpa; # added 2015-04-03
   trang = jing-trang; # added 2018-04-25
   transmission_gtk = transmission-gtk; # added 2018-01-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30ef4abfdc00..593d25e09b8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8614,9 +8614,6 @@ with pkgs;
   texinfo5 = callPackage ../development/tools/misc/texinfo/5.2.nix { };
   texinfo6 = callPackage ../development/tools/misc/texinfo/6.5.nix { };
   texinfo = texinfo6;
-  texinfoInteractive = appendToName "interactive" (
-    texinfo.override { interactive = true; }
-  );
 
   texi2html = callPackage ../development/tools/misc/texi2html { };
 
