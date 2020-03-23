From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2-perl: 1.24993
Date: Mon, 23 Mar 2020 13:20:59 +0000
Message-ID: <83213.patch.3eaf90583f5c@nixpkgs.nixlore.dev>
In-Reply-To: <83213@nixpkgs.nixlore.dev>
References: <83213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83213/commits/3eaf90583f5cce7da9f7b7dcd5213bcaa80250e6
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gtk2-perl/default.nix           | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/gtk2-perl/default.nix

diff --git a/pkgs/development/libraries/gtk2-perl/default.nix b/pkgs/development/libraries/gtk2-perl/default.nix
new file mode 100644
index 000000000000..3f99df73d0f2
--- /dev/null
+++ b/pkgs/development/libraries/gtk2-perl/default.nix
@@ -0,0 +1,47 @@
+{stdenv, fetchurl, bash, perl, gtk2, gtk2-x11, perlPackages}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk2-perl";
+  version = "1.24993";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/${pname}/Gtk2/${version}/Gtk2-${version}.tar.gz";
+    sha256 = "0ry9jfvfgdwzalxcvwsgr7plhk3agx7p40l0fqdf3vrf7ds47i29";
+  };
+
+  enableParallelBuilding = false;
+  doCheck = false;
+
+ perlDeps = [
+    perl
+    perlPackages.ExtUtilsDepends
+    perlPackages.ExtUtilsPkgConfig
+    perlPackages.Pango
+    perlPackages.Glib
+    perlPackages.Cairo
+ ];
+
+  buildInputs = perlDeps ++ [ gtk2 gtk2-x11 ];
+
+  buildPhase = ''
+    tar xvfz $src
+    
+    PERL5LIB=$PERL5LIB
+    export PERL5LIB
+    perl Makefile.PL PREFIX=$out
+    make
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://sourceforge.net/projects/gtk2-perl/";
+    description = "Perl bindings for Gtk+ 2.x";
+    license = licenses.lgpl2;
+    platforms = platforms.all;
+  };
+  
+  inherit perl;
+  inherit (perlPackages) Gtk2;
+  inherit gtk2;
+  inherit gtk2-x11;
+}
+
