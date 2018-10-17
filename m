From: "Christoph Neidahl (OPNA2608)" <christoph.neidahl@uni-leipzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] x11vnc: moving substitutions, commenting sed line
Date: Wed, 17 Oct 2018 08:23:34 +0000
Message-ID: <48613.patch.07f135c7f55c@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613/commits/07f135c7f55cfb96bd1e49170b98abbbb847da90
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved substitutions to postPatch phase and commented on workaround sed line, as requested in the code reviews
---
 pkgs/tools/X11/x11vnc/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/x11vnc/default.nix b/pkgs/tools/X11/x11vnc/default.nix
index 9e38a2bc888e..6dc785621b59 100644
--- a/pkgs/tools/X11/x11vnc/default.nix
+++ b/pkgs/tools/X11/x11vnc/default.nix
@@ -24,17 +24,21 @@ stdenv.mkDerivation rec {
       libvncserver
     ];
 
-  preConfigure = ''
-    configureFlags="--mandir=$out/share/man"
-
+  postPatch = ''
     substituteInPlace src/unixpw.c \
         --replace '"/bin/su"' '"/run/wrappers/bin/su"' \
         --replace '"/bin/true"' '"${coreutils}/bin/true"'
 
     sed -i -e '/#!\/bin\/sh/a"PATH=${xorg.xdpyinfo}\/bin:${xorg.xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' src/ssltools.h
+
+    # Xdummy script is currently broken, so we avoid building it. This removes everything Xdummy-related from the affected Makefile
     sed -i -e '/^\tXdummy.c\ \\$/,$d' -e 's/\tx11vnc_loop\ \\/\tx11vnc_loop/' misc/Makefile.am
   '';
 
+  preConfigure = ''
+    configureFlags="--mandir=$out/share/man"
+  '';
+
   meta = with stdenv.lib; {
     description = "A VNC server connected to a real X11 screen";
     homepage = https://github.com/LibVNC/x11vnc/;
