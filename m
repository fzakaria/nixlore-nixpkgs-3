From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] fprintd: update package
Date: Mon, 02 Feb 2015 19:05:48 +0000
Message-ID: <6107.patch.0867c43294be@nixpkgs.nixlore.dev>
In-Reply-To: <6107@nixpkgs.nixlore.dev>
References: <6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6107/commits/0867c43294bef1e8b5321e43582bd5500fd2e6af
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fprintd/default.nix | 18 ++++++++++--------
 pkgs/tools/security/fprintd/pod.patch   |  9 ---------
 2 files changed, 10 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/tools/security/fprintd/pod.patch

diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
index bc3fae3d4777..3535aef39e06 100644
--- a/pkgs/tools/security/fprintd/default.nix
+++ b/pkgs/tools/security/fprintd/default.nix
@@ -1,17 +1,19 @@
-{ stdenv, fetchurl, pkgconfig, libfprint, intltool, glib, dbus_glib, polkit, nss, pam, systemd }:
+{ stdenv, fetchgit, automake, autoconf, libtool, pkgconfig, gtk_doc
+, libfprint, intltool, glib, dbus_glib, polkit, nss, pam, systemd }:
 
 stdenv.mkDerivation rec {
-  name = "fprintd-0.5.1";
+  name = "fprintd";
 
-  src = fetchurl {
-    url = "http://people.freedesktop.org/~hadess/${name}.tar.xz";
-    sha256 = "0n3fh28cvqrhjig30lz1p075g0wd7jnhvz1j34n37c0cwc7rfmlj";
+  src = fetchgit {
+    url = "git://anongit.freedesktop.org/libfprint/fprintd";
+    rev = "f7c51b0d585eb63702f0d005081e53f44325df86";
+    sha256 = "1gmnn72ablfxvv13s0rms5f39hc4y2z97aq44d7l9hblnfn6wq12";
   };
 
-  patches = [ ./pod.patch ];
-
   buildInputs = [ libfprint glib dbus_glib polkit nss pam systemd ];
-  nativeBuildInputs = [ pkgconfig intltool ];
+  nativeBuildInputs = [ automake libtool autoconf gtk_doc pkgconfig intltool ];
+
+  configureScript = "./autogen.sh";
 
   configureFlags = [ "--with-systemdsystemunitdir=$(out)/lib/systemd/system" ];
 
diff --git a/pkgs/tools/security/fprintd/pod.patch b/pkgs/tools/security/fprintd/pod.patch
deleted file mode 100644
index 34cf6560cc54..000000000000
--- a/pkgs/tools/security/fprintd/pod.patch
+++ /dev/null
@@ -1,9 +0,0 @@
-diff -u -r fprintd-0.5.1/data/fprintd.pod fprintd-0.5.1-pod/data/fprintd.pod
---- fprintd-0.5.1/data/fprintd.pod	2013-06-26 13:10:17.000000000 +0200
-+++ fprintd-0.5.1-pod/data/fprintd.pod	2013-08-17 12:17:36.330332635 +0200
-@@ -100,3 +100,5 @@
- =over 8
- 
- =item B<dbus-daemon>, B<gnome-about-me>
-+
-+=back
