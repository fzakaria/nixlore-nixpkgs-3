From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos-manual: implement devmode using conveyorbelt
Date: Fri, 04 Dec 2026 12:55:07 +0000
Message-ID: <597489.patch.6afd11602bc8@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/6afd11602bc8ec353e03d50df5340acce0dd79f8
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/common.nix                         |  1 -
 .../manual/contributing-to-this-manual.chapter.md   |  4 +---
 nixos/doc/manual/default.nix                        |  4 ++--
 nixos/doc/manual/shell.nix                          | 13 +++++++++----
 4 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/common.nix b/nixos/doc/manual/common.nix
index 48d1d909492d..8efe8a6ceb39 100644
--- a/nixos/doc/manual/common.nix
+++ b/nixos/doc/manual/common.nix
@@ -1,4 +1,3 @@
 {
   outputPath = "share/doc/nixos";
-  indexPath = "index.html";
 }
diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index a98ce7fc9923..534acb4bab24 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -37,9 +37,7 @@ Make sure that your local files aren't added to Git history by adding the follow
 
 ### Live preview {#sec-contributing-devmode}
 
-Run [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual: it rebuilds on every change and reloads the page in your browser automatically.
-
-Changes to the renderer 'pkgs/by-name/ni/nixos-render-docs' need a manual restart. Run: `devmode` again.
+Run `devmode` for a live preview while editing the manual: it rebuilds on every change and reloads the page in your browser automatically.
 
 ## Testing redirects {#sec-contributing-redirects}
 
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 7ae644853123..ca10b3e55e05 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -229,7 +229,7 @@ rec {
         nixos-render-docs -j $NIX_BUILD_CORES manual html \
           ${escapeShellArgs renderArgs} \
           ./manual.md \
-          $dst/${common.indexPath}
+          $dst/index.html
 
         cp ${pkgs.roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dst/Roboto.ttf"
 
@@ -258,7 +258,7 @@ rec {
   manual = manualHTML;
 
   # Index page of the NixOS manual.
-  manualHTMLIndex = "${manualHTML}/${common.outputPath}/${common.indexPath}";
+  manualHTMLIndex = "${manualHTML}/${common.outputPath}/index.html";
 
   manualEpub =
     runCommand "nixos-manual-epub"
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index eb186b0f3e24..4dc0657d49de 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -5,10 +5,15 @@ let
   };
 
   common = import ./common.nix;
-  inherit (common) outputPath indexPath;
-  devmode = pkgs.devmode.override {
-    buildArgs = "${toString ../../release.nix} -A manualHTML.${builtins.currentSystem}";
-    open = "/${outputPath}/${indexPath}";
+  inherit (common) outputPath;
+
+  devmode = pkgs.writeShellApplication {
+    name = "devmode";
+    runtimeInputs = [ pkgs.conveyorbelt ];
+    text = ''
+      set -x
+      conveyorbelt "result/${outputPath}" -- nix-build ${toString ../../release.nix} -A manualHTML.${builtins.currentSystem}
+    '';
   };
   nixos-render-docs-redirects = pkgs.writeShellScriptBin "redirects" ''${pkgs.lib.getExe pkgs.nixos-render-docs-redirects} --file '${toString ./redirects.json}' "$@"'';
 in
