From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Adding FriBID plugin
Date: Tue, 03 Sep 2013 19:19:42 +0000
Message-ID: <908.patch.75edff177606@nixpkgs.nixlore.dev>
In-Reply-To: <908@nixpkgs.nixlore.dev>
References: <908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/908/commits/75edff177606da58daef44754e9180d06ef1d2db
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FriBID is an open source software for the Swedish e-id system called
BankID. FriBID also supports processor architectures and Linux/BSD
distributions that the official software doesn't support.
---
 .../mozilla-plugins/fribid/builder.sh         | 22 +++++++++++++++
 .../mozilla-plugins/fribid/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/mozilla-plugins/fribid/builder.sh
 create mode 100644 pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/fribid/builder.sh b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/builder.sh
new file mode 100644
index 000000000000..9f6e8fb38ef8
--- /dev/null
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/builder.sh
@@ -0,0 +1,22 @@
+source $stdenv/setup
+
+preConfigure() {
+  for pot in `awk -F '=' '/POTFILES=/{print $2}' translations/Makefile`; do
+    echo ${pot##../}
+  done > translations/POTFILES.in
+  cat translations/POTFILES.in
+  sed -i -e "/xgettext/d" translations/Makefile
+  sed -i -e "/template.pot:/a\\\tintltool-update --gettext-package=\$(PACKAGENAME) -o \$@ sv" translations/Makefile
+
+}
+
+postUnpack() {
+  mkdir -p $out/lib/mozilla/plugins
+}
+
+installPhase() {
+  cp -p plugin/libfribidplugin.so $out/lib/mozilla/plugins
+}
+
+genericBuild
+
diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
new file mode 100644
index 000000000000..f3f44b0a6bf1
--- /dev/null
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, pkgconfig, openssl, glib, libX11, gtk3, gettext, intltool }:
+
+stdenv.mkDerivation rec {
+  version = "1.0.2";
+  name = "fribid-1.0.2";
+  builder = ./builder.sh;
+  #name = "fribid-$version";
+
+  src = fetchurl {
+    url = https://fribid.se/releases/source/fribid-1.0.2.tar.bz2;
+    sha256 = "d7cd9adf04fedf50b266a5c14ddb427cbb263d3bc160ee0ade03aca9d5356e5c";
+  };
+
+  buildInputs = [ pkgconfig openssl libX11 gtk3 glib gettext intltool ];
+
+  configureFlags = "--plugin-path=/lib/mozilla/plugins";
+
+  passthru.mozillaPlugin = "/lib/mozilla/plugins";
+
+  meta = {
+    description = "A browser plugin to manage Swedish BankID:s";
+    homepage = http://fribid.se;
+    licenses = [ "GPLv2" "MPLv1" ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 191a91b5cbb2..6e2fa27fcf11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4021,6 +4021,8 @@ let
 
   fribidi = callPackage ../development/libraries/fribidi { };
 
+  fribid = callPackage ../applications/networking/browsers/mozilla-plugins/fribid { };
+
   funambol = callPackage ../development/libraries/funambol { };
 
   fam = gamin;
