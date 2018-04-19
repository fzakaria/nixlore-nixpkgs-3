From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] musl-utils: init
Date: Thu, 19 Apr 2018 22:42:18 +0000
Message-ID: <39176.patch.19a3d97c9c5f@nixpkgs.nixlore.dev>
In-Reply-To: <39176@nixpkgs.nixlore.dev>
References: <39176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39176/commits/19a3d97c9c5f0e4e63eccadb4feb93c5788aef4e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces musl-getconf, musl-getent, adds iconv util.
---
 pkgs/os-specific/linux/musl/utils.nix | 33 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       | 12 ++--------
 2 files changed, 35 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/os-specific/linux/musl/utils.nix

diff --git a/pkgs/os-specific/linux/musl/utils.nix b/pkgs/os-specific/linux/musl/utils.nix
new file mode 100644
index 000000000000..3e8bb0b06479
--- /dev/null
+++ b/pkgs/os-specific/linux/musl/utils.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl }:
+
+let
+  rev = "89a718d88ec7466e721f3bbe9ede5ffe58061d78";
+  fetchUtil = n: v: fetchurl {
+    name = "${n}.c";
+    url = "https://raw.githubusercontent.com/alpinelinux/aports/${rev}/main/musl/${n}.c";
+    sha256 = v;
+  };
+
+in stdenv.mkDerivation {
+  name = "musl-utils";
+
+  srcs = stdenv.lib.mapAttrsToList fetchUtil {
+    getconf = "0z14ml5343p5gapxw9fnbn2r72r7v2gk8662iifjrblh6sxhqzfq";
+    getent = "0b4jqnsmv1hjgcz7db3vd61k682aphl59c3yhwya2q7mkc6g48xk";
+    iconv = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
+  };
+
+  unpackPhase = ":";
+
+  buildPhase = ''
+    mkdir -p bin
+    for x in $srcs; do
+      $CC $x -o bin/$(basename $(stripHash $x) .c)
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    mv bin $out/
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2618fce479d..95cd009126ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13734,16 +13734,8 @@ with pkgs;
 
   musl = callPackage ../os-specific/linux/musl { };
   musl-fts = callPackage ../os-specific/linux/musl/fts.nix { };
-  musl-getconf = callPackage ../os-specific/linux/musl/getconf.nix { };
-  musl-getent = callPackage ../os-specific/linux/musl/getent.nix { };
-  getent =
-    if hostPlatform.isMusl then musl-getent
-    # This may not be right on other platforms, but preserves existing behavior
-    else /* if hostPlatform.libc == "glibc" then */ glibc.bin;
-
-  getconf =
-    if hostPlatform.isMusl then musl-getconf
-    else lib.getBin stdenv.cc.libc;
+
+  musl-utils = callPackage ../os-specific/linux/musl/utils.nix { };
 
   nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
              else unixtools.nettools;
