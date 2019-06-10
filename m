From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minecraft-overviewer: init at 0.13.90
Date: Mon, 10 Jun 2019 13:49:07 +0000
Message-ID: <62949.patch.1468501a3d33@nixpkgs.nixlore.dev>
In-Reply-To: <62949@nixpkgs.nixlore.dev>
References: <62949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62949/commits/1468501a3d3373d1dd3ba3ab641432dde4af9dc5
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-overviewer/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/games/minecraft-overviewer/default.nix

diff --git a/pkgs/games/minecraft-overviewer/default.nix b/pkgs/games/minecraft-overviewer/default.nix
new file mode 100644
index 000000000000..9bead5f326aa
--- /dev/null
+++ b/pkgs/games/minecraft-overviewer/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonApplication, pillow, numpy, pkgconfig, fetchurl, lib }:
+
+buildPythonApplication rec {
+  pname = "minecraft-overviewer";
+  version = "0.13.90";
+
+  propagatedBuildInputs = [ pillow numpy ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  src = fetchurl {
+    url = "https://overviewer.org/builds/src/131/overviewer-0.13.90.tar.gz";
+    sha256 = "0qlpliby2gypdhn4bfxwdphhjbvabvjy8smhpw24i4zcnqll97ya";
+  };
+
+  preBuild = ''
+    unpackFile ${pillow.src}
+    ln -s Pillow*/src/libImaging/Im*.h .
+    python setup.py build
+  '';
+
+  meta = with lib; {
+    description = "A command-line tool for rendering high-resolution maps of Minecraft worlds";
+    homepage = "https://overviewer.org/";
+    maintainers = with maintainers; [ lheckemann ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35db3e55f93a..e4f02f821dd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21615,6 +21615,8 @@ in
     minecraft-server_1_13_2
     minecraft-server_1_12_2;
 
+  minecraft-overviewer = python2Packages.callPackage ../games/minecraft-overviewer { };
+
   moon-buggy = callPackage ../games/moon-buggy {};
 
   multimc = libsForQt5.callPackage ../games/multimc { };
