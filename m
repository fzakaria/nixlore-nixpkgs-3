From: "Jason Miller" <aidenn0@geocities.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tigervnc: correct default ssh client path
Date: Thu, 07 Sep 2017 17:18:44 +0000
Message-ID: <29084.patch.65e228007de0@nixpkgs.nixlore.dev>
In-Reply-To: <29084@nixpkgs.nixlore.dev>
References: <29084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29084/commits/65e228007de0dd09463c4f9d0231d40744555c8d
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -via command sets up an ssh tunnel, but is hardcoded to /usr/bin/ssh
upstream.  This patches it to use the nixpkgs openssh client.
---
 pkgs/tools/admin/tigervnc/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
index 3df01dccced8..0be0263a969c 100644
--- a/pkgs/tools/admin/tigervnc/default.nix
+++ b/pkgs/tools/admin/tigervnc/default.nix
@@ -5,7 +5,7 @@
 , cmake, gettext, libtool
 , glproto, mesa_glu
 , gnutls, pam, nettle
-, xterm }:
+, xterm, openssh }:
 
 with stdenv.lib;
 
@@ -91,6 +91,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+    substituteInPlace vncviewer/vncviewer.cxx \
+     --replace '"/usr/bin/ssh' '"${openssh}/bin/ssh'
+     '';
+
   meta = {
     homepage = http://www.tigervnc.org/;
     license = stdenv.lib.licenses.gpl2Plus;
