From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute: don't fixate CONFDIR
Date: Sat, 25 Jul 2015 22:21:32 +0000
Message-ID: <8991.patch.e9eea045f4a2@nixpkgs.nixlore.dev>
In-Reply-To: <8991@nixpkgs.nixlore.dev>
References: <8991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8991/commits/e9eea045f4a272f08eda72fcabc2432fe636f4f1
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed in order add rules and route multiple uplinks
---
 pkgs/os-specific/linux/iproute/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index 15e25861f275..ff10603a04a7 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -10,6 +10,10 @@ stdenv.mkDerivation rec {
 
   patch = [ ./vpnc.patch ];
 
+  postPatch = ''
+    sed -i -e "/CONFDIR/d" Makefile
+  '';
+
   preConfigure = ''
     patchShebangs ./configure
     sed -e '/ARPDDIR/d' -i Makefile
@@ -19,7 +23,6 @@ stdenv.mkDerivation rec {
     "DESTDIR="
     "LIBDIR=$(out)/lib"
     "SBINDIR=$(out)/sbin"
-    "CONFDIR=$(out)/etc"
     "DOCDIR=$(out)/share/doc/${name}"
     "MANDIR=$(out)/share/man"
   ];
