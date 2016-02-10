From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdbg: init at 2.5.5
Date: Wed, 10 Feb 2016 03:27:52 +0000
Message-ID: <12915.patch.63dc1bd55c78@nixpkgs.nixlore.dev>
In-Reply-To: <12915@nixpkgs.nixlore.dev>
References: <12915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12915/commits/63dc1bd55c782b35456600a797e581566ae993ee
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/kdbg/default.nix | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/misc/kdbg/default.nix

diff --git a/pkgs/development/tools/misc/kdbg/default.nix b/pkgs/development/tools/misc/kdbg/default.nix
new file mode 100644
index 000000000000..5dc1f795dc37
--- /dev/null
+++ b/pkgs/development/tools/misc/kdbg/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, cmake, kdelibs, automoc4, gdb, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "kdbg-${version}";
+  version = "2.5.5";
+  src = fetchurl {
+    url = "mirror://sourceforge/kdbg/${version}/${name}.tar.gz";
+    sha256 = "0yc8hy8ip6din2jjq4r8cd8jnda0kry2abcy8i12yxcd4n4lqglq";
+  };
+
+  buildInputs = [ cmake kdelibs automoc4 gdb makeWrapper ];
+
+  patchPhase = ''
+    sed '6 a \
+    include(CheckIncludeFiles)' -i kdbg/CMakeLists.txt
+  '';
+
+  fixupPhase = ''
+    wrapProgram $out/bin/kdbg --prefix PATH : "${gdb}/bin"
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = http://www.kdbg.org/;
+    description = ''
+      A graphical user interface to gdb, the GNU debugger. It provides an
+      intuitive interface for setting breakpoints, inspecting variables, and
+      stepping through code.
+    '';
+    platform = unix;
+    license = license.gpl2;
+    maintainer = [ maintainers.eduarrrd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92fd1d49a661..f4b6474103ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2069,6 +2069,10 @@ let
     lua = lua5_2_compat;
   };
 
+  kdbg = callPackage ../development/tools/misc/kdbg {
+    inherit (pkgs.kde4) kdelibs;
+  };
+
   kippo = callPackage ../servers/kippo { };
 
   kzipmix = callPackage_i686 ../tools/compression/kzipmix { };
