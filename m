From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meson: append new items to rpath
Date: Sat, 04 Nov 2017 05:26:18 +0000
Message-ID: <31228.patch.7214d0f6f7a6@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228/commits/7214d0f6f7a6467205761f87973140727154e1b3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some apps require an internal library, that needs to be added to rpath.
In 8f95aef531de13e6fffc62a31b4106f745d647ec, we removed the rpath fixup,
breaking these apps.

This commit re-adds the fixup but modifies it to keep the old rpath.

Closes: #31222
---
 .../tools/build-managers/meson/default.nix           |  6 +++---
 .../tools/build-managers/meson/rpath.patch           | 12 ++++++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/meson/rpath.patch

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 8e4c5d4801a4..a421c6c4f4ad 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -18,9 +18,9 @@ python3Packages.buildPythonApplication rec {
     popd
   '';
 
-  postPatch = ''
-    sed -i -e 's|e.fix_rpath(install_rpath)||' mesonbuild/scripts/meson_install.py
-  '';
+  patches = [
+    ./rpath.patch
+  ];
 
   setupHook = ./setup-hook.sh;
 
diff --git a/pkgs/development/tools/build-managers/meson/rpath.patch b/pkgs/development/tools/build-managers/meson/rpath.patch
new file mode 100644
index 000000000000..e5af5f108ed4
--- /dev/null
+++ b/pkgs/development/tools/build-managers/meson/rpath.patch
@@ -0,0 +1,12 @@
+diff --git a/mesonbuild/scripts/depfixer.py b/mesonbuild/scripts/depfixer.py
+index ee63147d..2fb768f0 100644
+--- a/mesonbuild/scripts/depfixer.py
++++ b/mesonbuild/scripts/depfixer.py
+@@ -313,6 +313,7 @@ class Elf(DataSizes):
+         if not new_rpath:
+             self.remove_rpath_entry(entrynum)
+         else:
++            new_rpath += b':' + old_rpath
+             self.bf.seek(rp_off)
+             self.bf.write(new_rpath)
+             self.bf.write(b'\0')
