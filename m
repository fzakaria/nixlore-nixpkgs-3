From: "NickBeljaev" <nickbeljaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] solvespace 2.x branch
Date: Wed, 13 Dec 2017 23:05:31 +0000
Message-ID: <32651.patch.0b4da6a61c26@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651/commits/0b4da6a61c26690e9f1333ceb3d8e9bd7c33de76
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/solvespace/2.x.nix | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/graphics/solvespace/2.x.nix

diff --git a/pkgs/applications/graphics/solvespace/2.x.nix b/pkgs/applications/graphics/solvespace/2.x.nix
new file mode 100644
index 000000000000..b520d3d78fc9
--- /dev/null
+++ b/pkgs/applications/graphics/solvespace/2.x.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchgit, cmake, pkgconfig, zlib, libpng, cairo, freetype
+, json_c, fontconfig, gtkmm2, pangomm, glew, mesa_glu, xlibs, pcre
+, wrapGAppsHook
+}:
+stdenv.mkDerivation rec {
+  name = "solvespace-2.x";
+  rev = "b1d87bf284b32e875c8edba592113e691ea10bcd";
+  src = fetchgit {
+    url = https://github.com/solvespace/solvespace;
+    inherit rev;
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkgconfig cmake wrapGAppsHook
+  ];
+  buildInputs = [
+    zlib libpng cairo freetype
+    json_c fontconfig gtkmm2 pangomm glew mesa_glu
+    xlibs.libpthreadstubs xlibs.libXdmcp pcre
+  ];
+  enableParallelBuilding = true;
+
+  preConfigure = ''
+    patch CMakeLists.txt <<EOF
+    @@ -20,9 +20,9 @@
+     # NOTE TO PACKAGERS: The embedded git commit hash is critical for rapid bug triage when the builds
+     # can come from a variety of sources. If you are mirroring the sources or otherwise build when
+     # the .git directory is not present, please comment the following line:
+    -include(GetGitCommitHash)
+    +# include(GetGitCommitHash)
+     # and instead uncomment the following, adding the complete git hash of the checkout you are using:
+    -# set(GIT_COMMIT_HASH 0000000000000000000000000000000000000000)
+    +set(GIT_COMMIT_HASH $rev)
+    EOF
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/solvespace.desktop \
+      --replace /usr/bin/ $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A parametric 3d CAD program";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.edef ];
+    platforms = platforms.linux;
+    homepage = http://solvespace.com;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57c15125d2a3..b08359b977dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4519,6 +4519,7 @@ with pkgs;
   solr = callPackage ../servers/search/solr { };
 
   solvespace = callPackage ../applications/graphics/solvespace { };
+  solvespace2x = callPackage ../applications/graphics/solvespace/2.x.nix { };
 
   sonarr = callPackage ../servers/sonarr { };
 
