From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] Remove g500-control
Date: Fri, 04 Nov 2016 02:12:00 +0000
Message-ID: <20142.patch.3bb889c34bb3@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/3bb889c34bb3f3a11c9116b33123d1765d375284
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources no longer available
---
 pkgs/tools/misc/g500-control/default.nix | 34 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/tools/misc/g500-control/default.nix

diff --git a/pkgs/tools/misc/g500-control/default.nix b/pkgs/tools/misc/g500-control/default.nix
deleted file mode 100644
index 9d42c7d68d53..000000000000
--- a/pkgs/tools/misc/g500-control/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation {
-  name = "g500-control-0.0.1";
-
-  src = fetchurl {
-    url = "http://g500-control.googlecode.com/files/g500_control_0.0.1.tar.gz";
-    sha256 = "1xlg9lpxnk3228k81y1i6jjh4df1p4jh64g54w969g6a6v6dazvb";
-  };
-
-  unpackPhase = ''
-    mkdir -p g500-control
-    tar -C g500-control/ -xf $src
-  '';
-
-  buildPhase = ''
-    cd g500-control
-    gcc -o g500-control *.c
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin/
-    cp g500-control $out/bin/
-  '';
-
-  meta = {
-    homepage = http://code.google.com/p/g500-control/;
-    description = "Configure Logitech G500's internal profile under Linux";
-    license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ the-kenny ];
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8984fa925e54..6672f3550a4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1726,8 +1726,6 @@ in
 
   uni2ascii = callPackage ../tools/text/uni2ascii { };
 
-  g500-control = callPackage ../tools/misc/g500-control { };
-
   galculator = callPackage ../applications/misc/galculator {
     gtk = gtk3;
   };
