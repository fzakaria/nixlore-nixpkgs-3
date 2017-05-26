From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit: add patch for Bug 96977
Date: Fri, 26 May 2017 21:12:10 +0000
Message-ID: <26138.patch.59a5a401bb99@nixpkgs.nixlore.dev>
In-Reply-To: <26138@nixpkgs.nixlore.dev>
References: <26138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26138/commits/59a5a401bb996f2b3c917465acb31108a4dfc7ff
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reference : https://bugs.freedesktop.org/show_bug.cgi?id=96977
---
 pkgs/development/libraries/polkit/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
index c1f8725f6f7c..3bb5f06a1438 100644
--- a/pkgs/development/libraries/polkit/default.nix
+++ b/pkgs/development/libraries/polkit/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, glib, expat, pam, intltool, spidermonkey_17
 , gobjectIntrospection, libxslt, docbook_xsl, docbook_xml_dtd_412
-, useSystemd ? stdenv.isLinux, systemd }:
+, useSystemd ? stdenv.isLinux, systemd, fetchpatch }:
 
 let
 
@@ -29,6 +29,15 @@ stdenv.mkDerivation rec {
     ++ [ libxslt docbook_xsl docbook_xml_dtd_412 ] # man pages
     ++ stdenv.lib.optional useSystemd systemd;
 
+  patches = [
+    # https://bugs.freedesktop.org/show_bug.cgi?id=96977
+    (fetchpatch {
+      url = "https://bugs.freedesktop.org/attachment.cgi?id=125189";
+      sha256 = "1y2cakbrcxrhzj5dyj5acj7kl8phc54pr7xzv1jh73744j2hdi5b";
+      name = "systemd-session.patch";
+    })
+  ];
+
   # Ugly hack to overwrite hardcoded directories
   # TODO: investigate a proper patch which will be accepted upstream
   # After update it's good to check the sources via:
