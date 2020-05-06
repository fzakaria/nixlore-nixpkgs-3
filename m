From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] themix-import-images: init at 1.13.2.1
Date: Wed, 06 May 2020 04:52:40 +0000
Message-ID: <87054.patch.8c6799b187fc@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/8c6799b187fc0f512b34e619a879760964876999
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/default.nix     |  2 +
 .../misc/themix/import-images/default.nix     | 40 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/misc/themix/import-images/default.nix

diff --git a/pkgs/applications/misc/themix/default.nix b/pkgs/applications/misc/themix/default.nix
index cf8fd70b8d8c..3e37e5987398 100644
--- a/pkgs/applications/misc/themix/default.nix
+++ b/pkgs/applications/misc/themix/default.nix
@@ -4,9 +4,11 @@ rec {
   themix-gui = callPackage ./gui {
     unwrapped = callPackage ./gui/unwrapped.nix {};
     plugins = with themixPlugins; [
+      import-images
     ];
   };
 
   themixPlugins = {
+    import-images = callPackage ./import-images {};
   };
 }
diff --git a/pkgs/applications/misc/themix/import-images/default.nix b/pkgs/applications/misc/themix/import-images/default.nix
new file mode 100644
index 000000000000..b2f718c75936
--- /dev/null
+++ b/pkgs/applications/misc/themix/import-images/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, themix-gui, python3
+# TODO: These optional python packages are not available in nixpkgs.
+# , enableColorthief ? false
+# , enableColorz ? false
+# , enableHaishoku ? false
+}:
+
+let
+  inherit (stdenv.lib) optionals;
+in
+
+stdenv.mkDerivation rec {
+  pname = "themix-import-images";
+
+  inherit (themix-gui) version src;
+
+  propagatedBuildInputs = with python3.pkgs; [ pillow ];
+
+  buildPhase = ''
+    runHook preBuild
+    python -O -m compileall plugins/import_pil
+    runHook postBuild
+  '';
+
+  # No tests
+  doCheck = false;
+
+  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+
+  installTargets = "install_import_images";
+
+  meta = {
+    description = "Plugin for Themix GUI designer to get color palettes from images";
+    inherit (themix-gui.meta)
+    homepage
+    license
+    maintainers
+    platforms;
+  };
+}
