From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] wezterm: added plugin support
Date: Wed, 09 Dec 2026 10:45:47 +0000
Message-ID: <599780.patch.a54a2cb8b31b@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/a54a2cb8b31bb51fa395ecf24863d4c773ffee40
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209104547.KJFHG_Ax0gomrI8Aik2p3th74cCYZrVdDfVkomL_D8k@z>

---
 pkgs/by-name/we/wezterm/package.nix      |  2 ++
 pkgs/by-name/we/wezterm/with-plugins.nix | 42 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/we/wezterm/with-plugins.nix

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index c59ebf3c1d42..f303915ebd81 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -162,6 +162,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     };
 
     updateScript = ./update.sh;
+
+    withPlugins = plugins: callPackage ./with-plugins.nix { inherit plugins; };
   };
 
   meta = {
diff --git a/pkgs/by-name/we/wezterm/with-plugins.nix b/pkgs/by-name/we/wezterm/with-plugins.nix
new file mode 100644
index 000000000000..d0658ed55811
--- /dev/null
+++ b/pkgs/by-name/we/wezterm/with-plugins.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  symlinkJoin,
+  wezterm,
+  plugins ? [ ],
+}:
+/*
+  `plugins`
+   :  A list of wezterm plugins to install alongside wezterm. For example:
+
+      ~~~
+      pkgs.wezterm.withPlugins [
+        pkgs.weztermPlugins.chord
+      ]
+      ~~~
+
+      Plugins are symlinked into `$out/share/wezterm/plugins/` and are also
+      available via `passthru.plugins`. Use `programs.wezterm.plugins` to load
+      them declaratively in the generated wezterm configuration.
+*/
+symlinkJoin {
+  name = "${wezterm.pname}-with-plugins-${wezterm.version}";
+
+  paths = [ wezterm ];
+
+  postBuild = ''
+    mkdir -p $out/share/wezterm/plugins
+    ${lib.concatMapStringsSep "\n" (p: ''
+      ln -s ${p} $out/share/wezterm/plugins/${lib.getName p}
+    '') plugins}
+  '';
+
+  passthru = {
+    inherit plugins wezterm;
+  };
+
+  meta = removeAttrs wezterm.meta [
+    "name"
+    "outputsToInstall"
+    "position"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56cc3d0ee3fb..2dfef001cdfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7117,6 +7117,8 @@ with pkgs;
 
   nushellPlugins = recurseIntoAttrs (callPackage ../by-name/nu/nushell/plugins { });
 
+  weztermPlugins = recurseIntoAttrs (callPackage ../by-name/we/wezterm/plugins { });
+
   net-tools =
     # some platforms refer back to this from unixtools, so this is needed to
     # break the cycle
