From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] brainworkshop: init at 2020-01-20
Date: Tue, 10 Mar 2020 07:16:34 +0000
Message-ID: <82220.patch.6c69adf6241f@nixpkgs.nixlore.dev>
In-Reply-To: <82220@nixpkgs.nixlore.dev>
References: <82220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82220/commits/6c69adf6241f2c0f5a896074f88b148dc4a0d84b
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/brainworkshop/changes.patch | 13 +++++++++
 pkgs/games/brainworkshop/default.nix   | 37 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/games/brainworkshop/changes.patch
 create mode 100644 pkgs/games/brainworkshop/default.nix

diff --git a/pkgs/games/brainworkshop/changes.patch b/pkgs/games/brainworkshop/changes.patch
new file mode 100644
index 000000000000..91e032d1baf6
--- /dev/null
+++ b/pkgs/games/brainworkshop/changes.patch
@@ -0,0 +1,13 @@
+diff --git a/brainworkshop.pyw b/brainworkshop.pyw
+index b373906..8582188 100644
+--- a/brainworkshop.pyw
++++ b/brainworkshop.pyw
+@@ -4757,7 +4757,7 @@ def scale_brain(dt):
+     brain_graphic.draw()
+     if brain_graphic.width < 56:
+         mode.shrink_brain = False
+-        pyglet.clock.unschedule(shrink_brain)
++        pyglet.clock.unschedule(scale_brain)
+         brain_graphic.scale = 1
+         brain_graphic.position = (field.center_x - brain_graphic.width//2,
+                            field.center_y - brain_graphic.height//2 + 40)
diff --git a/pkgs/games/brainworkshop/default.nix b/pkgs/games/brainworkshop/default.nix
new file mode 100644
index 000000000000..515bcdf3efb2
--- /dev/null
+++ b/pkgs/games/brainworkshop/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitHub, python36 }:
+
+stdenv.mkDerivation rec {
+  pname = "brainworkshop";
+  version = "2020-01-20";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "samcv";
+    rev = "e33c4c7ee34ce058dc4e099f2cf32db4d56582f3";
+    sha256 = "100j348dkrm1a6cym1wynl0xaas5apavpa3vwxj0d4s8n87a4dvn";
+  };
+
+  buildInputs = [
+    (python36.withPackages (ps: with ps; [
+      future
+      pyglet
+    ]))
+  ];
+
+  patches = [ ./changes.patch ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r ./* $out/bin/
+    mv $out/bin/brainworkshop{.pyw,}
+    chmod +x $out/bin/brainworkshop
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/samcv/brainworkshop";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ mt-caret ];
+    description = "Fork of the popular brainworkshop game";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 269cfe4fe0d6..8a50245abaf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23005,6 +23005,8 @@ in
 
   braincurses = callPackage ../games/braincurses { };
 
+  brainworkshop = callPackage ../games/brainworkshop { };
+
   brogue = callPackage ../games/brogue { };
 
   bsdgames = callPackage ../games/bsdgames { };
