From: "Jeff Simpson" <jeff@syncrodoka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added choqok build
Date: Thu, 05 Mar 2015 14:12:58 +0000
Message-ID: <6674.patch.2b0a3cd085cc@nixpkgs.nixlore.dev>
In-Reply-To: <6674@nixpkgs.nixlore.dev>
References: <6674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6674/commits/2b0a3cd085cc6495e51f8be95d4d63bb0208ec08
X-GitHub-Login: fooblahblah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/choqok/default.nix     | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/choqok/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/choqok/default.nix b/pkgs/applications/networking/instant-messengers/choqok/default.nix
new file mode 100644
index 000000000000..9b16404b6208
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/choqok/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, cmake, qt4, perl, gettext, libXScrnSaver
+, kdelibs, kdepimlibs, automoc4, pkgconfig, phonon, qca2, qjson, qoauth }:
+
+let
+  pn = "choqok";
+  v = "1.5";
+in
+
+stdenv.mkDerivation rec {
+  name = "${pn}-${v}";
+
+  src = fetchurl {
+    url = "http://downloads.sourceforge.net/project/choqok/Choqok/choqok-1.5.tar.xz";
+    sha256 = "5cb97ac4cdf9db4699bb7445a9411393073d213fea649ab0713f659f1308efe4";
+  };
+
+  buildInputs = [ cmake qt4 perl gettext libXScrnSaver kdelibs kdepimlibs
+    automoc4 pkgconfig phonon qca2 qjson qoauth ];
+
+  meta = with stdenv.lib; {
+    description = "A KDE microblogging client";
+    repositories.git = git://anongit.kde.org/choqok;
+    license = "GPL";
+    inherit (kdelibs.meta) maintainers platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa0b0d32fb8e..c0710dfaed2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12647,6 +12647,8 @@ let
 
       calligra = callPackage ../applications/office/calligra { eigen = eigen2; };
 
+      choqok = callPackage ../applications/networking/instant-messengers/choqok { };
+
       colord-kde = callPackage ../tools/misc/colord-kde { };
 
       digikam = if builtins.compareVersions "4.9" kde4.release == 1 then
