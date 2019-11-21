From: "Luke Gorrie" <luke@snabb.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys-withGui: New wrapper derivation with GUI runtime dependencies
Date: Thu, 21 Nov 2019 09:23:53 +0000
Message-ID: <73856.patch.7d5ffd70c843@nixpkgs.nixlore.dev>
In-Reply-To: <73856@nixpkgs.nixlore.dev>
References: <73856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73856/commits/7d5ffd70c8433b23b4212733d8305054af3b033d
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new package called 'yosys-withGui' that is
identical to yosys but wraps the bin/yosys script to setup runtime
dependencies needed for the "show" command i.e. to graphically
visualize a design.

I have consciously avoided changing the existing yosys derivation
because it takes a long time to build. The new derivation simply
copies yosys out of the Nix store and then hacks the wrapper in place.
---
 .../compilers/yosys/gui-wrapper.nix           | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/compilers/yosys/gui-wrapper.nix

diff --git a/pkgs/development/compilers/yosys/gui-wrapper.nix b/pkgs/development/compilers/yosys/gui-wrapper.nix
new file mode 100644
index 000000000000..1e3dfe08e717
--- /dev/null
+++ b/pkgs/development/compilers/yosys/gui-wrapper.nix
@@ -0,0 +1,23 @@
+# This derivation provides a drop-in replacement for the "yosys"
+# package with a wrapper to setup the runtime GUI dependencies for the
+# "show" command.
+{ stdenv, yosys, runCommand, makeWrapper,
+  graphviz, psmisc, python3Packages, hicolor-icon-theme, gnome3 }:
+
+# Runtime dependencies for the "show" command.
+let guiPackages = [ graphviz psmisc python3Packages.xdot ]; in
+
+runCommand yosys.pname
+  { inherit yosys;
+    version = yosys.version;
+    meta = yosys.meta;
+    buildInputs = [ makeWrapper ];
+  }
+  ''
+  cp -a $yosys $out
+  chmod +w $out/bin
+  wrapProgram $out/bin/yosys \
+    --prefix PATH ':' ${stdenv.lib.makeBinPath guiPackages} \
+    --prefix XDG_DATA_DIRS ':' \
+      "${hicolor-icon-theme}/share:${gnome3.adwaita-icon-theme}/share"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26c16020742e..717f6bfc5bbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8853,6 +8853,8 @@ in
 
   yosys = callPackage ../development/compilers/yosys { };
 
+  yosys-withGui = callPackage ../development/compilers/yosys/gui-wrapper.nix { };
+
   z88dk = callPackage ../development/compilers/z88dk { };
 
   zulip = callPackage ../applications/networking/instant-messengers/zulip { };
