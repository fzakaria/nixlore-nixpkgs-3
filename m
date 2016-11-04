From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] Remove ttysnoop
Date: Fri, 04 Nov 2016 02:11:57 +0000
Message-ID: <20142.patch.cc7c28332b3d@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/cc7c28332b3d795c7a806024f051317795bd1b9d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer exists
---
 pkgs/os-specific/linux/ttysnoop/default.nix   | 38 -------------------
 .../linux/ttysnoop/default.upstream           |  3 --
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/ttysnoop/default.nix
 delete mode 100644 pkgs/os-specific/linux/ttysnoop/default.upstream

diff --git a/pkgs/os-specific/linux/ttysnoop/default.nix b/pkgs/os-specific/linux/ttysnoop/default.nix
deleted file mode 100644
index 670c96083443..000000000000
--- a/pkgs/os-specific/linux/ttysnoop/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{stdenv, fetchurl}:
-let
-  s = # Generated upstream information
-  rec {
-    baseName="ttysnoop";
-    version="0.12d.k26";
-    name="${baseName}-${version}";
-    hash="0jb2zchaiqmmickj0la7wjw3sf9vy65qfhhs11yrzx4mmwkp0395";
-    url="http://sysd.org/stas/files/active/0/ttysnoop-0.12d.k26.tar.gz";
-    sha256="0jb2zchaiqmmickj0la7wjw3sf9vy65qfhhs11yrzx4mmwkp0395";
-  };
-  buildInputs = [
-  ];
-in
-stdenv.mkDerivation {
-  inherit (s) name version;
-  inherit buildInputs;
-  src = fetchurl {
-    inherit (s) url sha256;
-  };
-  preBuild = ''
-    sed -e "s@/sbin@$out/sbin@g" -i Makefile
-    sed -e "s@/usr/man@$out/share/man@g" -i Makefile
-    mkdir -p "$out/share/man/man8"
-    mkdir -p "$out/sbin"
-  '';
-  postInstall = ''
-    mkdir -p "$out/etc"
-    cp snooptab.dist "$out/etc/snooptab"
-  '';
-  meta = {
-    inherit (s) version;
-    description = "A tool to clone input and output of another tty/pty to the current one";
-    license = stdenv.lib.licenses.gpl2 ;
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/os-specific/linux/ttysnoop/default.upstream b/pkgs/os-specific/linux/ttysnoop/default.upstream
deleted file mode 100644
index 905a639c31e7..000000000000
--- a/pkgs/os-specific/linux/ttysnoop/default.upstream
+++ /dev/null
@@ -1,3 +0,0 @@
-url http://sysd.org/stas/node/35
-ensure_choice
-version '.*-([0-9a-z.]+)[.]tar[.].*' '\1'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f49dae92bfe..8984fa925e54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3920,8 +3920,6 @@ in
 
   ttyrec = callPackage ../tools/misc/ttyrec { };
 
-  ttysnoop = callPackage ../os-specific/linux/ttysnoop {};
-
   ttylog = callPackage ../tools/misc/ttylog { };
 
   twitterBootstrap = callPackage ../development/web/twitter-bootstrap {};
