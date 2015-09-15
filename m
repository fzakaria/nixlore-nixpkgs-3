From: "Rongsong Shen" <shenrs@cn.ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Tk: init at 804.033
Date: Tue, 15 Sep 2015 02:55:09 +0000
Message-ID: <9868.patch.fbb8fa5e22d4@nixpkgs.nixlore.dev>
In-Reply-To: <9868@nixpkgs.nixlore.dev>
References: <9868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9868/commits/fbb8fa5e22d40176d5cac2883e0535ada416a085
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index da4b4e4931f7..d5da07f693d2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10485,4 +10485,25 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  Tk = buildPerlPackage {
+    name = "Tk-804.033";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/S/SR/SREZIC/Tk-804.033.tar.gz;
+      sha256 = "84756e9b07a2555c8eecf88e63d5cbbba9b1aa97b1e71a3d4aa524a7995a88ad";
+    };
+
+    buildInputs = [ pkgs.xlibs.libXext pkgs.xlibs.libX11 pkgs.libpng ];
+
+    configurePhase=''
+        perl Makefile.PL PREFIX=$out X11LIB=${pkgs.xlibs.libX11}/lib X11INC=${pkgs.xlibs.libX11}/include 
+    '';
+
+    NIX_CFLAGS_LINK = "-lpng";
+
+    meta = {
+      description = "A Graphical User Interface Toolkit";
+      license = "unrestricted";
+    };
+  };
+
 }; in self
