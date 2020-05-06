From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] themix-theme-oomox: init at 1.12
Date: Wed, 06 May 2020 04:52:41 +0000
Message-ID: <87054.patch.216ae12ceda0@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/216ae12ceda0fc5848498e888067b19ef18207b7
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/default.nix     |  2 +
 .../misc/themix/theme-oomox/default.nix       | 59 +++++++++++++++++++
 .../misc/themix/theme-oomox/writable.patch    | 15 +++++
 3 files changed, 76 insertions(+)
 create mode 100644 pkgs/applications/misc/themix/theme-oomox/default.nix
 create mode 100644 pkgs/applications/misc/themix/theme-oomox/writable.patch

diff --git a/pkgs/applications/misc/themix/default.nix b/pkgs/applications/misc/themix/default.nix
index 3e37e5987398..6f9901943e39 100644
--- a/pkgs/applications/misc/themix/default.nix
+++ b/pkgs/applications/misc/themix/default.nix
@@ -5,10 +5,12 @@ rec {
     unwrapped = callPackage ./gui/unwrapped.nix {};
     plugins = with themixPlugins; [
       import-images
+      theme-oomox
     ];
   };
 
   themixPlugins = {
     import-images = callPackage ./import-images {};
+    theme-oomox = callPackage ./theme-oomox {};
   };
 }
diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
new file mode 100644
index 000000000000..28406fc578fe
--- /dev/null
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchFromGitHub, python3, bc, sassc, glib, libxml2, gdk-pixbuf
+, gtk-engine-murrine
+}:
+
+stdenv.mkDerivation rec {
+  pname = "themix-theme-oomox";
+  version = "1.12";
+
+  src = fetchFromGitHub {
+    owner = "themix-project";
+    repo = "oomox-gtk-theme";
+    rev = version;
+    sha256 = "015yj9hl283dsgphkva441r1fr580wiyssm4s2x4xfjprqksxg8w";
+  };
+
+  patches = [
+    # themix-gui generates customized theme by `cp -r` theme skeleton to
+    # working directory and modifying it. As the skeleton is in nix store and
+    # not writable, the copied one is not modifiable.
+    ./writable.patch
+  ];
+
+  postPatch = ''
+    patchShebangs .
+
+    for bin in packaging/bin/*; do
+        sed -i "$bin" -e "s@\(/opt/oomox/\)@$out\1@"
+    done
+  '';
+
+  nativeBuildInputs = [ python3 ];
+
+  propagatedBuildInputs = [ bc sassc glib libxml2 gdk-pixbuf ];
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  buildPhase = ''
+    runHook preBuild
+    python -O -m compileall .
+    runHook postBuild
+  '';
+
+  # No tests
+  doCheck = false; 
+
+  installFlags = [ "-f Makefile_oomox_plugin" "DESTDIR=$(out)" "PREFIX=" ];
+
+  postInstall = ''
+    cp -r __pycache__ "$out/opt/oomox/plugins/theme_oomox"/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Oomox theme plugin for Themix GUI designer";
+    inherit (src.meta) homepage;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ mnacamura ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/misc/themix/theme-oomox/writable.patch b/pkgs/applications/misc/themix/theme-oomox/writable.patch
new file mode 100644
index 000000000000..787575820bf7
--- /dev/null
+++ b/pkgs/applications/misc/themix/theme-oomox/writable.patch
@@ -0,0 +1,15 @@
+diff --git a/change_color.sh b/change_color.sh
+index f1c72574..39155b07 100755
+--- a/change_color.sh
++++ b/change_color.sh
+@@ -209,8 +209,10 @@ rm -fr "$DEST_PATH"
+ mkdir -p "$DEST_PATH"
+ echo -e "\nBuilding theme at $DEST_PATH\n"
+ cp -r "$SRC_PATH/src/index.theme" "$DEST_PATH"
++chmod +w "$DEST_PATH/index.theme"
+ for FILEPATH in "${PATHLIST[@]}"; do
+ 	cp -r "$SRC_PATH/$FILEPATH" "$DEST_PATH"
++	chmod -R +w "$DEST_PATH/$(basename $FILEPATH)"
+ done
+ 
+ 
