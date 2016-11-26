From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3: newer git rev, build extra binaries
Date: Sat, 26 Nov 2016 03:37:33 +0000
Message-ID: <20724.patch.c4650769f53c@nixpkgs.nixlore.dev>
In-Reply-To: <20724@nixpkgs.nixlore.dev>
References: <20724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20724/commits/c4650769f53cd61ad2c0127e1de4d3278d85f562
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/f3/default.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
index e7f20b1e6b3d..0ea8b1b89867 100644
--- a/pkgs/tools/filesystems/f3/default.nix
+++ b/pkgs/tools/filesystems/f3/default.nix
@@ -1,21 +1,35 @@
-{ stdenv, fetchFromGitHub }:
-
+{ stdenv, fetchFromGitHub
+, parted, udev
+}:
+let
+  version = "unstable-2016-11-26";
+in
 stdenv.mkDerivation rec {
   name = "f3-${version}";
-  version = "6.0";
 
   enableParallelBuilding = true;
 
   src = fetchFromGitHub {
     owner = "AltraMayor";
     repo = "f3";
-    rev = "v${version}";
-    sha256 = "1azi10ba0h9z7m0gmfnyymmfqb8380k9za8hn1rrw1s442hzgnz2";
+    rev = "eabf001f69a788e64912bc9e812c118a324077d5";
+    sha256 = "0ypqyqwqiy3ynssdd9gamk1jxywg6avb45ndlzhv3wxh2qcframm";
   };
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  buildInputs = [ parted udev ];
+
   patchPhase = "sed -i 's/-oroot -groot//' Makefile";
 
+  buildFlags   = [ "CFLAGS=-fgnu89-inline"  # HACK for weird gcc incompatibility with -O2
+                   "all"                    # f3read, f3write
+                   "extra"                  # f3brew, f3fix, f3probe
+                 ];
+
+  installFlags = [ "PREFIX=$(out)"
+                   "install"
+                   "install-extra"
+                 ];
+
   meta = {
     description = "Fight Flash Fraud";
     homepage = http://oss.digirati.com.br/f3/;
