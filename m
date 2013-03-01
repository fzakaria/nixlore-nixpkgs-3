From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] gstreamer: Update to new upstream version 1.0.3.
Date: Fri, 01 Mar 2013 22:42:05 +0000
Message-ID: <350.patch.01d8420f64ae@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/01d8420f64ae699bd2bc60615303fda4841e514c
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been a while since I've worked on GStreamer, so version 1.0 has been
released already.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gstreamer/gstreamer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/gstreamer/default.nix
index 62729778376e..52f0ad95c1de 100644
--- a/pkgs/development/libraries/gstreamer/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamer/default.nix
@@ -1,14 +1,14 @@
 { fetchurl, stdenv, perl, python, bison, flex, pkgconfig, glib, libxml2 }:
 
 stdenv.mkDerivation rec {
-  name = "gstreamer-0.11.93";
+  name = "gstreamer-1.0.3";
 
   src = fetchurl {
     urls =
       [ "${meta.homepage}/src/gstreamer/${name}.tar.xz"
         "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "aa925faddbfbc9d8f8d1289d781736e6aa116c75ba7a48ca1b3d78d397c1095a";
+    sha256 = "69ac49e2ae9cd2ea5f789de641aeb338bb8731961acfced08ae1c76a797fe6b1";
   };
 
   buildInputs = [ perl python bison flex pkgconfig ];
