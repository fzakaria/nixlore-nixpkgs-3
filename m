From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] theia-ide-with-plugins: add builder for adding plugins to theia
Date: Tue, 08 Sep 2026 08:33:06 +0000
Message-ID: <561191.patch.435e985a7b2d@nixpkgs.nixlore.dev>
In-Reply-To: <561191@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191/commits/435e985a7b2dd06243fd9b2520cbcbe2e7b85dfa
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../th/theia-ide-with-plugins/package.nix     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/th/theia-ide-with-plugins/package.nix

diff --git a/pkgs/by-name/th/theia-ide-with-plugins/package.nix b/pkgs/by-name/th/theia-ide-with-plugins/package.nix
new file mode 100644
index 000000000000..ae2d59f5ec31
--- /dev/null
+++ b/pkgs/by-name/th/theia-ide-with-plugins/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  buildEnv,
+  symlinkJoin,
+  theia-ide,
+  makeWrapper,
+  plugins ? [ ],
+}:
+
+let
+  wrappedVersion = lib.getVersion theia-ide;
+  wrappedPkgName = theia-ide.pname;
+  combinedPluginsDrv = buildEnv {
+    name = "theia-plugins";
+    paths = plugins;
+    postBuild = ''
+      mkdir -p $out/share/theia-ide/resources/app/plugins
+      if [ -d "$out/share/vscode/extensions" ]
+      then
+        mv $out/share/vscode/extensions/* $out/share/theia-ide/resources/app/plugins/
+        rm -r $out/share/vscode
+      fi
+    '';
+  };
+in
+symlinkJoin {
+  pname = "${wrappedPkgName}-with-plugins";
+  version = wrappedVersion;
+  nativeBuildInputs = [ makeWrapper ];
+  paths = [
+    theia-ide
+    combinedPluginsDrv
+  ];
+  postBuild = ''
+    mv $out/bin/${theia-ide.meta.mainProgram} $out/bin/.${theia-ide.meta.mainProgram}-wrapped
+    makeWrapper $out/bin/.${theia-ide.meta.mainProgram}-wrapped $out/bin/${theia-ide.meta.mainProgram} \
+      --set THEIA_PLUGINS local-dir:$out/share/theia-ide/resources/app/plugins
+  '';
+  strictDeps = true;
+  __structuredAttrs = true;
+  meta = theia-ide.meta;
+}
