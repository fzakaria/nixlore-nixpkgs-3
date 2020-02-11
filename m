From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libindicator: Fix indicator path
Date: Tue, 11 Feb 2020 14:25:38 +0000
Message-ID: <79832.patch.c0ef8f6890f6@nixpkgs.nixlore.dev>
In-Reply-To: <79832@nixpkgs.nixlore.dev>
References: <79832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79832/commits/c0ef8f6890f6ea0f621251e4c3610fb77da524c0
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently mate-indicator-applet doesn't find indicator-application, this commit fixes that
---
 pkgs/development/libraries/libindicator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libindicator/default.nix b/pkgs/development/libraries/libindicator/default.nix
index 33691f79a4c8..17f73098c16a 100644
--- a/pkgs/development/libraries/libindicator/default.nix
+++ b/pkgs/development/libraries/libindicator/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace configure \
       --replace 'LIBINDICATOR_LIBS+="$LIBM"' 'LIBINDICATOR_LIBS+=" $LIBM"'
+    substituteInPlace libindicator/indicator3-0.4.pc.in.in \
+      --replace 'indicatordir=''${libdir}' 'indicatordir=/run/current-system/sw/lib'
     for f in {build-aux/ltmain.sh,configure,m4/libtool.m4}; do
       substituteInPlace $f\
         --replace /usr/bin/file ${file}/bin/file
