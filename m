From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaft: init at 0.2.9
Date: Sun, 29 Jan 2017 19:29:20 +0000
Message-ID: <22261.c275939369@nixpkgs.nixlore.dev>
In-Reply-To: <22261@nixpkgs.nixlore.dev>
References: <22261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22261#issuecomment-275939369
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this didn't build very well for me. Well it built but never installed anything but a few empty directories. I changed the expression a little:
```diff
diff --git a/pkgs/applications/misc/yaft/default.nix b/pkgs/applications/misc/yaft/default.nix
index a1708c6..9d717e0 100644
--- a/pkgs/applications/misc/yaft/default.nix
+++ b/pkgs/applications/misc/yaft/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pkgconfig, ncurses, readline }:
+{ stdenv, fetchFromGitHub, ncurses }:
 
 stdenv.mkDerivation rec {
   version = "0.2.9";
@@ -11,10 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "0l1ig8wm545kpn4l7186rymny83jkahnjim290wsl7hsszfq1ckd";
   };
 
-  installPhase = ''
-    mkdir -p $out/{bin,share/man}
-    DESTDIR=$out PREFIX=$out/bin/ MANPREFIX=$out/share/man/
-  '';
+  buildInputs = [ ncurses ];
+
+  installFlags = [ "PREFIX=$(out)" "MANPREFIX=$(out)/share/man/" ];
 
   meta = {
     homepage = "https://github.com/uobikiemukot/yaft";
```
and with that it appears to build and install OK.
