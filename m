From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pygtkglext: init at 1.1.0
Date: Mon, 25 Jun 2018 08:43:02 +0000
Message-ID: <42555.patch.f058c710a0ea@nixpkgs.nixlore.dev>
In-Reply-To: <42555@nixpkgs.nixlore.dev>
References: <42555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42555/commits/f058c710a0ea4e50e197a255941bd44fe0ad6dc9
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a rather old library that is a dependency of the xpra client.
If it's not provided, the xpra client warns you.
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../python-modules/pygtkglext/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygtkglext/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d99ce88d61ef..fa225f17c6d2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2839,6 +2839,11 @@
     github = "nthorne";
     name = "Niklas Thörne";
   };
+  numinit = {
+    email = "me@numin.it";
+    github = "numinit";
+    name = "Morgan Jones";
+  };
   nyanloutre = {
     email = "paul@nyanlout.re";
     github = "nyanloutre";
diff --git a/pkgs/development/python-modules/pygtkglext/default.nix b/pkgs/development/python-modules/pygtkglext/default.nix
new file mode 100644
index 000000000000..314e2f53fe10
--- /dev/null
+++ b/pkgs/development/python-modules/pygtkglext/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, buildPythonPackage, pkgconfig, gtk2, pygtk, gtkglext, pygobject2
+, libglade ? null, libGLU, xorg, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "pygtkglext";
+  version = "1.1.0";
+  format = "other";
+
+  disabled = isPy3k;
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/1.1/${pname}-${version}.tar.gz";
+    sha256 = "18vq07f65rgxdnplc59sh3mc55800ir6cshcbv8ffvmzc16c04lp";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  propagatedBuildInputs = [
+    pygtk pygobject2 gtk2 gtkglext
+    libGLU xorg.libXmu
+  ];
+  configureFlags = "--disable-gtkglext-test";
+
+  meta = {
+    description = "Python GTK GL extension bindings";
+    homepage = https://projects-old.gnome.org/gtkglext/index.html ;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.numinit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a47c17a5a87a..6cf366254633 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -384,6 +384,10 @@ in {
   pygtail = callPackage ../development/python-modules/pygtail { };
 
   pygtk = callPackage ../development/python-modules/pygtk { libglade = null; };
+  pygtkglext = callPackage ../development/python-modules/pygtkglext {
+    libglade = pkgs.gnome2.libglade;
+    gtkglext = pkgs.gnome2.gtkglext;
+  };
 
   pygtksourceview = callPackage ../development/python-modules/pygtksourceview { };
 
