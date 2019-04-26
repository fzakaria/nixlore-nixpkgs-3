From: "Robert Irelan" <rirelan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Point exec_prefix to installed location of fcitx-remote
Date: Fri, 26 Apr 2019 19:53:48 +0000
Message-ID: <60285.patch.15a225f2996c@nixpkgs.nixlore.dev>
In-Reply-To: <60285@nixpkgs.nixlore.dev>
References: <60285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60285/commits/15a225f2996c2e5277de471ac4b0e07a8d71c67f
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes errors like this printed to the console when changing settings using `fcitx-config-gtk3`:

```
(fcitx-config-gtk3:17980): GLib-WARNING **: 12:24:47.394: GError set over the top of a previous GError or uninitialized memory.
This indicates a bug in someone's code. You must ensure an error is NULL before it's set.
The overwriting error message was: Failed to execute child process “/nix/store/02i4q909l3jk6080zb57jmd23ra4244x-fcitx-configtool-0.4.10/bin/fcitx-remote” (No such file or directory)
```
---
 pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
index e10ffae4a51e..d9e10ae110c1 100644
--- a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
+++ b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
@@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
   buildInputs = [ makeWrapper fcitx cmake isocodes gtk3
     gnome3.adwaita-icon-theme ];
 
+  # Point exec_prefix to installed location of fcitx-remote (in the fcitx
+  # package).
+  preConfigure = ''
+    sed -ie '/^set(exec_prefix /d' CMakeLists.txt
+    substituteInPlace config.h.in \
+      --subst-var-by exec_prefix ${fcitx}
+  '';
+
   preFixup = ''
     wrapProgram $out/bin/fcitx-config-gtk3 \
       --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS";
