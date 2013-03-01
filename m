From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] gstreamer: Update to version 0.11.92.
Date: Fri, 01 Mar 2013 22:41:53 +0000
Message-ID: <350.patch.43da333bc1de@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/43da333bc1de566b662bd84d364874a2097b48cd
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already includes the version 1.0 API, so we'll expect things to break badly
very soon. According to an official announcement, the API is final and won't
change (except minor and absolutely necessary) until versions aufter 1.0.

See the release announcement here:

http://gstreamer.freedesktop.org/news/#2012-06-07T16:43:00Z
Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gstreamer/gstreamer/default.nix   | 4 ++--
 pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/gstreamer/default.nix
index 5d33e7bff03d..195be4ab40ca 100644
--- a/pkgs/development/libraries/gstreamer/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamer/default.nix
@@ -1,14 +1,14 @@
 { fetchurl, stdenv, perl, bison, flex, pkgconfig, glib, libxml2 }:
 
 stdenv.mkDerivation rec {
-  name = "gstreamer-0.10.36";
+  name = "gstreamer-0.11.92";
 
   src = fetchurl {
     urls =
       [ "${meta.homepage}/src/gstreamer/${name}.tar.xz"
         "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "1nkid1n2l3rrlmq5qrf5yy06grrkwjh3yxl5g0w58w0pih8allci";
+    sha256 = "5e41428eea3f62711bede6fd9457ac836874215fcfe5d6775c3f2000452da281";
   };
 
   buildInputs = [ perl bison flex pkgconfig ];
diff --git a/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh b/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh
index ad184dc21e99..cdd918201eda 100644
--- a/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh
+++ b/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh
@@ -1,7 +1,7 @@
 addGstreamerLibPath () {
-    if test -d "$1/lib/gstreamer-0.10"
+    if test -d "$1/lib/gstreamer-1.0"
     then
-        export GST_PLUGIN_PATH="${GST_PLUGIN_PATH}${GST_PLUGIN_PATH:+:}$1/lib/gstreamer-0.10"
+        export GST_PLUGIN_PATH="${GST_PLUGIN_PATH}${GST_PLUGIN_PATH:+:}$1/lib/gstreamer-1.0"
     fi
 }
 
