From: "Servilio Afre Puentes" <afrepues@sharcnet.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 15:21:51 +0000
Message-ID: <28796.patch.3866caf98dd7@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796/commits/3866caf98dd7ff45b7bfc617c5c22a653ff2d873
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be added as a separate package because the API
changes in 3.0, see:

https://mail.gnome.org/archives/gmime-devel-list/2017-April/msg00002.html
https://developer.gnome.org/gmime/3.0/gmime-changes-3-0.html
https://github.com/jstedfast/gmime/blob/3fd646c95503acb0d11bf67afde1c7bdd4fcc341/PORTING
---
 pkgs/development/libraries/gmime/3.0.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/gmime/3.0.nix

diff --git a/pkgs/development/libraries/gmime/3.0.nix b/pkgs/development/libraries/gmime/3.0.nix
new file mode 100644
index 000000000000..2a9e3df2eb7e
--- /dev/null
+++ b/pkgs/development/libraries/gmime/3.0.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, pkgconfig, glib, gpgme, zlib, libgpgerror, libidn, gobjectIntrospection }:
+
+stdenv.mkDerivation rec {
+  name = "gmime-3.0.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gmime/3.0/${name}.tar.xz";
+    sha256 = "001y93b8mq9alzkvli6vfh3pzdcn5c5iy206ml23lzhhhvm5k162";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  buildInputs = [
+    glib gpgme zlib libgpgerror libidn gobjectIntrospection
+  ];
+  nativeBuildInputs = [ pkgconfig ];
+
+  configureFlags = [ "--enable-introspection=yes" ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = https://github.com/jstedfast/gmime/;
+    description = "A C/C++ library for creating, editing and parsing MIME messages and structures";
+    maintainers = [ stdenv.lib.maintainers.chaoflow ];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 141c024ed645..a75132b13b45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8105,6 +8105,8 @@ with pkgs;
 
   gmime = callPackage ../development/libraries/gmime { };
 
+  gmime3 = callPackage ../development/libraries/gmime/3.0.nix { };
+
   gmm = callPackage ../development/libraries/gmm { };
 
   gmp4 = callPackage ../development/libraries/gmp/4.3.2.nix { }; # required by older GHC versions
