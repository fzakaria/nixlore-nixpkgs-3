From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] gst-plugins: Update all plugins to version v1.0.3.
Date: Fri, 01 Mar 2013 22:42:06 +0000
Message-ID: <350.patch.be3a216fed23@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/be3a216fed23ab2a49a09f2ced5e1d80b058aeff
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you're wondering why I'm not using base32 SHA256: The upstream already
provides SHA256 hashes, so I found it more clear to use those as-is so you could
easily compare them without converting using nix-hash or whatnot.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../libraries/gstreamer/gst-plugins-bad/default.nix           | 4 ++--
 .../libraries/gstreamer/gst-plugins-base/default.nix          | 4 ++--
 .../libraries/gstreamer/gst-plugins-good/default.nix          | 4 ++--
 .../libraries/gstreamer/gst-plugins-ugly/default.nix          | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix
index 31f33358a0ae..68068930915e 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix
@@ -2,14 +2,14 @@
 , libdvdnav, libdvdread }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-bad-0.11.93";
+  name = "gst-plugins-bad-1.0.3";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-bad/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "b233098ce9e7b5f3e123ca60faedd0794aee2ed00d87a04884646bdb2195d7a6";
+    sha256 = "2eae746be0b4c7fa2f1e057c91bd36940d7c25593ab612b707904461360031f0";
   };
 
   buildInputs =
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix
index 1621865b9270..c446a6e5ca84 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-base-0.11.93";
+  name = "gst-plugins-base-1.0.3";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-base/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "d0cce74557a7815c0a9dae7ae9241eea6314478e0bfa3759dbac1b63bcff51d8";
+    sha256 = "066ba8a7fa709a25ad291f7b21329b73f513637aafceee00396e588e723d7f9e";
   };
 
   patchPhase = ''
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix
index 8b6281878e66..fab0da5d6dd2 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-good-0.11.93";
+  name = "gst-plugins-good-1.0.3";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-good/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "6ef9b537284f0cd9e727d31f36eef907333d16e7deb6d61a93df738f00c5c93c";
+    sha256 = "92ab8bdee2e539a5302c1b0c8d460e638da33ebf89142caee210cb0c9720c68e";
   };
 
   configureFlags = "--disable-oss";
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix
index a852d73453c4..c7e09c4cbca2 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix
@@ -2,14 +2,14 @@
 , libmad, libdvdread, libmpeg2, libcdio, a52dec }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-ugly-0.11.93";
+  name = "gst-plugins-ugly-1.0.3";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "d6654430c65e620fc9bd3d471bca43993eb698fe0a0b23bab76f4fd46cccbb30";
+    sha256 = "b8f4cfef12201f19c53a4cde7bc4fef995740c566ea45921d4473f3714e4d8c0";
   };
 
   buildInputs =
