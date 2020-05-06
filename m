From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] themix-icons-papirus: init at 1.13.2.1
Date: Wed, 06 May 2020 04:52:42 +0000
Message-ID: <87054.patch.53927c1a3cbe@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/53927c1a3cbe86cc0384db80360efeb7627d1e2b
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/default.nix     |  2 +
 .../misc/themix/icons-papirus/default.nix     | 49 +++++++++++++++++++
 .../misc/themix/icons-papirus/writable.patch  | 12 +++++
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/misc/themix/icons-papirus/default.nix
 create mode 100644 pkgs/applications/misc/themix/icons-papirus/writable.patch

diff --git a/pkgs/applications/misc/themix/default.nix b/pkgs/applications/misc/themix/default.nix
index 6f9901943e39..4e00e4c9c258 100644
--- a/pkgs/applications/misc/themix/default.nix
+++ b/pkgs/applications/misc/themix/default.nix
@@ -6,11 +6,13 @@ rec {
     plugins = with themixPlugins; [
       import-images
       theme-oomox
+      icons-papirus
     ];
   };
 
   themixPlugins = {
     import-images = callPackage ./import-images {};
     theme-oomox = callPackage ./theme-oomox {};
+    icons-papirus = callPackage ./icons-papirus {};
   };
 }
diff --git a/pkgs/applications/misc/themix/icons-papirus/default.nix b/pkgs/applications/misc/themix/icons-papirus/default.nix
new file mode 100644
index 000000000000..626ac3c54781
--- /dev/null
+++ b/pkgs/applications/misc/themix/icons-papirus/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, themix-gui, python3, papirus-icon-theme }:
+
+stdenv.mkDerivation rec {
+  pname = "themix-icons-papirus";
+
+  inherit (themix-gui) version src;
+
+  patches = [
+    # themix-gui generates customized theme by `cp -r` theme skeleton to
+    # working directory and modifying it. As the skeleton is in nix store and
+    # not writable, the copied one is not modifiable.
+    ./writable.patch
+  ];
+
+  postPatch = ''
+    patchShebangs plugins/icons_papirus
+
+    # No need to remove .git*
+    sed -i Makefile -e '/$(RM) -r .\+\.git\*/d'
+
+    # Fix original Papirus icon path
+    sed -i plugins/icons_papirus/change_color.sh \
+        -e 's@$root/papirus-icon-theme@${papirus-icon-theme.src}@'
+  '';
+
+  nativeBuildInputs = [ python3 ];
+
+  buildPhase = ''
+    runHook preBuild
+    python -O -m compileall plugins/icons_papirus
+    runHook postBuild
+  '';
+
+  # No tests
+  doCheck = false; 
+
+  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+
+  installTargets = "install_icons_papirus";
+
+  meta = {
+    description = "Papirus icons plugin for Themix GUI designer";
+    inherit (themix-gui.meta)
+    homepage
+    license
+    maintainers
+    platforms;
+  };
+}
diff --git a/pkgs/applications/misc/themix/icons-papirus/writable.patch b/pkgs/applications/misc/themix/icons-papirus/writable.patch
new file mode 100644
index 000000000000..f2ec475c6fcc
--- /dev/null
+++ b/pkgs/applications/misc/themix/icons-papirus/writable.patch
@@ -0,0 +1,12 @@
+diff --git a/plugins/icons_papirus/change_color.sh b/plugins/icons_papirus/change_color.sh
+index ecbc1e6a..b286fa0c 100755
+--- a/plugins/icons_papirus/change_color.sh
++++ b/plugins/icons_papirus/change_color.sh
+@@ -114,6 +114,7 @@ dark_stroke_fallback="$(darker "$ICONS_COLOR" 56)"
+ 
+ echo ":: Copying theme template..."
+ cp -R "$root/papirus-icon-theme/Papirus" "$tmp_dir/"
++chmod -R +w "$tmp_dir/Papirus"
+ echo "== Template was copied to $tmp_dir"
+ 
+ 
