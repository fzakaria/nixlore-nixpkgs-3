From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechat: add FHS wrapper to configure plugins
Date: Sat, 02 Sep 2017 16:26:22 +0000
Message-ID: <28897.patch.784ccb6244b2@nixpkgs.nixlore.dev>
In-Reply-To: <28897@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897/commits/784ccb6244b2f00eb6bc3066c40e57c3ffca84e6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/wrapper.nix        | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/weechat/wrapper.nix

diff --git a/pkgs/applications/networking/irc/weechat/wrapper.nix b/pkgs/applications/networking/irc/weechat/wrapper.nix
new file mode 100644
index 000000000000..60f8baf56a0b
--- /dev/null
+++ b/pkgs/applications/networking/irc/weechat/wrapper.nix
@@ -0,0 +1,29 @@
+let
+  weechatDefault = "$HOME/.weechat";
+in
+  { weechat, plugins ? {}, buildFHSUserEnv
+  , homeDir ? weechatDefault, term ? "xterm" }:
+
+  let
+    weechat' =
+      if homeDir == weechatDefault
+      then weechat
+      else weechat.override { inherit homeDir; };
+
+    termScript = ''
+      export TERM=${term}
+    '';
+
+    pluginScripts = map (a: ''
+      mkdir -p ${homeDir}/$(dirname ${a})
+      cp -f ${plugins."${a}"}/share/$(basename ${a}) ${homeDir}/${a}
+    '') (builtins.attrNames plugins);
+  in
+    buildFHSUserEnv {
+      name = "weechat-wrapper";
+
+      targetPkgs = (_: [ weechat' ] ++ (builtins.attrValues plugins));
+      runScript = "${weechat'}/bin/weechat";
+
+      profile = builtins.concatStringsSep "\n" ([ termScript ] ++ pluginScripts);
+    }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82e8cd91fba8..172ab48122ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16920,6 +16920,8 @@ with pkgs;
     inherit (luaPackages) cjson;
   };
 
+  weechat-wrapper = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
+
   westonLite = callPackage ../applications/window-managers/weston {
     pango = null;
     freerdp = null;
