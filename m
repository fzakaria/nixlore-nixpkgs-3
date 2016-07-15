From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-make: 2.6.7 -> 2.6.8
Date: Fri, 15 Jul 2016 10:01:50 +0000
Message-ID: <16981.patch.7c3c92655bc9@nixpkgs.nixlore.dev>
In-Reply-To: <16981@nixpkgs.nixlore.dev>
References: <16981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16981/commits/7c3c92655bc99a452775c524960471362f7a6c6f
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/gnustep/make/default.nix   | 30 ++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnustep/make/default.nix b/pkgs/development/tools/build-managers/gnustep/make/default.nix
index a58273e6086e..477a549327da 100644
--- a/pkgs/development/tools/build-managers/gnustep/make/default.nix
+++ b/pkgs/development/tools/build-managers/gnustep/make/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl }:
 
-let version = "2.6.7"; in
+let version = "2.6.8"; in
 stdenv.mkDerivation rec {
   name = "gnustep-make-${version}";
 
   src = fetchurl {
     url = "http://ftpmain.gnustep.org/pub/gnustep/core/${name}.tar.gz";
-    sha256 = "1r2is23xdg4qirckb6bd4lynfwnnw5d9522wib3ndk1xgirmfaqi";
+    sha256 = "0r00439f7vrggdwv60n8p626gnyymhq968i5x9ad2i4v6g8x4gk0";
   };
 
   patchPhase = ''
@@ -16,19 +16,41 @@ stdenv.mkDerivation rec {
       --replace 'makedir = $(DESTDIR)' 'makedir = ' \
       --replace 'mandir  = $(DESTDIR)' 'mandir  = '
 
+    substituteInPlace configure \
+      --replace /Library/GNUstep "$out"
+
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+
     substituteInPlace FilesystemLayouts/apple \
       --replace /usr/local ""
 
-    substituteInPlace configure \
-      --replace /Library/GNUstep "$out"
+  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
+
+    substituteInPlace FilesystemLayouts/fhs \
+      --replace /usr/local "."
+
   '';
 
   installFlags = "DESTDIR=$(out)";
 
+  configureFlags =
+    if stdenv.isLinux then [ "--with-layout=fhs" ]
+    else [ "--with-layout=apple" ];
+
   postInstall = ''
     mkdir -p $out/nix-support
+
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+
     cat >$out/nix-support/setup-hook <<EOF
       . $out/Library/GNUstep/Makefiles/GNUstep.sh
     EOF
+
+  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
+
+    cat >$out/nix-support/setup-hook <<EOF
+      . $out/share/GNUstep/Makefiles/GNUstep.sh
+    EOF
+
   '';
 }
