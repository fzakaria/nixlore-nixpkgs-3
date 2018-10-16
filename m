From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikzit: init as 2.0-rc2
Date: Tue, 16 Oct 2018 06:31:45 +0000
Message-ID: <48527.patch.6d81221cc919@nixpkgs.nixlore.dev>
In-Reply-To: <48527@nixpkgs.nixlore.dev>
References: <48527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48527/commits/6d81221cc919f83919d5d9d350ad9564cb19dccd
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tikzit/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/graphics/tikzit/default.nix

diff --git a/pkgs/applications/graphics/tikzit/default.nix b/pkgs/applications/graphics/tikzit/default.nix
new file mode 100644
index 000000000000..b1a36896d2da
--- /dev/null
+++ b/pkgs/applications/graphics/tikzit/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, qmake, flex, bison }:
+
+stdenv.mkDerivation rec {
+  name = "tikzit-${version}";
+  version = "2.0-rc2";
+
+  src = fetchFromGitHub {
+    owner = "tikzit";
+    repo = "tikzit";
+    rev = "v${version}";
+    sha256 = "119cc8p82cf78rha711zxm4pzmazwgiv81w2qbwwwxd2mkhjwflx";
+  };
+
+  buildInputs = [ qmake flex bison ];
+
+  preBuild = ''
+    sed -i '/DESTDIR/d' tikzit.pro
+    echo "DESTDIR = build" >> tikzit.pro
+    qmake
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r $srcdir/build/source/build/* $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A graphical tool for rapidly creating graphs and diagrams using PGF/TikZ";
+    homepage = http://tikzit.github.io/;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.mgttlinger ];
+    platforms   = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a3da230798e..3447c793f5d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5622,6 +5622,8 @@ with pkgs;
 
   tie = callPackage ../development/tools/misc/tie { };
 
+  tikzit = libsForQt5.callPackage ../applications/graphics/tikzit { };
+
   tilix = callPackage ../applications/misc/tilix { };
 
   tinc_pre = callPackage ../tools/networking/tinc/pre.nix { };
