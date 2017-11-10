From: "Charles Strahan" <charles@cstrahan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-with-plugins: fix ibus-setup
Date: Fri, 10 Nov 2017 00:05:54 +0000
Message-ID: <31458.patch.1bd6447e0acb@nixpkgs.nixlore.dev>
In-Reply-To: <31458@nixpkgs.nixlore.dev>
References: <31458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31458/commits/1bd6447e0acbdcddc2e4b195ef9648fdb279d688
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes ibus-daemon find ibus-setup through a env var,
so we can continue to leave Python out of the ibus closure.
---
 pkgs/tools/inputmethods/ibus/default.nix      | 13 ++++++++++++-
 .../tools/inputmethods/ibus/setup-patch.patch | 13 +++++++++++++
 pkgs/tools/inputmethods/ibus/wrapper.nix      | 19 +++++++++++++++++--
 3 files changed, 42 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/inputmethods/ibus/setup-patch.patch

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 3fd29d65f369..8e3baa81ae10 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -66,6 +66,15 @@ in stdenv.mkDerivation rec {
     sha256 = "07py16jb81kd7vkqhcia9cb2avsbg5jswp2kzf0k4bprwkxppd9n";
   };
 
+  patches = [
+    # The ibus-with-plugins wrapper will set an environment variable so that
+    # `ibus-daemon` knows where to find `ibus-setup`.
+    # This patches the pre-generated C code (generated from the original Vala
+    # source); if we want to support compilation of the original Vala source,
+    # we'll need to rework this patch.
+    ./setup-patch.patch
+  ];
+
   postPatch = ''
     # These paths will be set in the wrapper.
     sed -e "/export IBUS_DATAROOTDIR/ s/^.*$//" \
@@ -116,8 +125,10 @@ in stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase = "$out/bin/ibus version";
 
+  # The ibus-with-plugins wrapper will provide the ibus-setup executable.
+  # This is done to keep the closure small.
   postInstall = ''
-    moveToOutput "bin/ibus-setup" "$dev"
+    rm "$out/bin/ibus-setup"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/inputmethods/ibus/setup-patch.patch b/pkgs/tools/inputmethods/ibus/setup-patch.patch
new file mode 100644
index 000000000000..4b5393ea2aab
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus/setup-patch.patch
@@ -0,0 +1,13 @@
+diff --git a/ui/gtk3/panel.c b/ui/gtk3/panel.c
+index f1a8eea..1fc8ce9 100644
+--- a/ui/gtk3/panel.c
++++ b/ui/gtk3/panel.c
+@@ -4527,7 +4527,7 @@ static void panel_show_setup_dialog (Panel* self) {
+ 		}
+ 		self->priv->m_setup_pid = (GPid) 0;
+ 	}
+-	_tmp3_ = g_build_filename (BINDIR, "ibus-setup", NULL);
++	_tmp3_ = g_build_filename (getenv("NIX_IBUS_SETUP_PATH"), NULL);
+ 	binary = _tmp3_;
+ 	{
+ 		const gchar* _tmp4_;
diff --git a/pkgs/tools/inputmethods/ibus/wrapper.nix b/pkgs/tools/inputmethods/ibus/wrapper.nix
index d41ba1e791f9..1d002c92a49e 100644
--- a/pkgs/tools/inputmethods/ibus/wrapper.nix
+++ b/pkgs/tools/inputmethods/ibus/wrapper.nix
@@ -1,11 +1,19 @@
 { stdenv, runCommand, makeWrapper, lndir
 , dconf, hicolor_icon_theme, ibus, librsvg, plugins
+, python3Packages
+, gobjectIntrospection
 }:
 
 let
   name = "ibus-with-plugins-" + (builtins.parseDrvName ibus.name).version;
+  python = python3Packages.python;
   env = {
-    buildInputs = [ ibus ] ++ plugins;
+    buildInputs = [ ibus ] ++ plugins ++ [
+      python python3Packages.pygobject3
+
+      # we need gobjectIntrospection for shell hook (to set $GI_TYPELIB_PATH)
+      gobjectIntrospection
+    ];
     nativeBuildInputs = [ lndir makeWrapper ];
     propagatedUserEnvPackages = [ hicolor_icon_theme ];
     paths = [ ibus ] ++ plugins;
@@ -21,7 +29,13 @@ let
         done
     done
 
-    for prog in ibus; do
+    cat > $out/bin/ibus-setup <<EOF
+    #!${stdenv.shell}
+    exec ${python}/bin/python ${ibus}/share/ibus/setup/main.py "\$@"
+    EOF
+    chmod +x $out/bin/ibus-setup
+
+    for prog in ibus ibus-setup; do
         wrapProgram "$out/bin/$prog" \
           --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
           --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
@@ -42,6 +56,7 @@ let
 
     for prog in ibus-daemon; do
         wrapProgram "$out/bin/$prog" \
+          --set NIX_IBUS_SETUP_PATH $out/bin/ibus-setup \
           --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
           --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
           --prefix GIO_EXTRA_MODULES : "${stdenv.lib.getLib dconf}/lib/gio/modules" \
