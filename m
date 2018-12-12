From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vscode-extensions: init vim, github, theme-onelight
Date: Wed, 12 Dec 2018 19:59:42 +0000
Message-ID: <51921.patch.99262f87c329@nixpkgs.nixlore.dev>
In-Reply-To: <51921@nixpkgs.nixlore.dev>
References: <51921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51921/commits/99262f87c329858ed13874b6a5fbd7ea3f5fb12b
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix       |  7 ++++++
 .../misc/vscode-extensions/github/default.nix | 23 +++++++++++++++++++
 .../theme-onelight/default.nix                | 23 +++++++++++++++++++
 pkgs/misc/vscode-extensions/vim/default.nix   | 23 +++++++++++++++++++
 4 files changed, 76 insertions(+)
 create mode 100644 pkgs/misc/vscode-extensions/github/default.nix
 create mode 100644 pkgs/misc/vscode-extensions/theme-onelight/default.nix
 create mode 100644 pkgs/misc/vscode-extensions/vim/default.nix

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 59938b76fe0b..15465142667b 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -28,4 +28,11 @@ rec {
   ms-python.python = callPackage ./python {};
 
   WakaTime.vscode-wakatime = callPackage ./wakatime {};
+
+  vscodevim.vim = callPackage ./vim {};
+
+  github.vscode-pull-request-github = callPackage ./github {};
+
+  akamud.vscode-theme-onelight = callPackage ./theme-onelight {};
+
 }
diff --git a/pkgs/misc/vscode-extensions/github/default.nix b/pkgs/misc/vscode-extensions/github/default.nix
new file mode 100644
index 000000000000..906731c9a3c2
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/github/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, vscode-utils }:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+  buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-pull-request-github";
+      publisher = "github";
+      version = "0.3.1";
+      sha256 = "16d8lkq0jyv4n9cysrmzlfi32bdy96dx3qsq4w971yr3r9xhqhzx";
+    };
+
+    meta = with stdenv.lib; {
+      description = ''
+        Pull Request Provider for GitHub
+      '';
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        garbas
+      ];
+    };
+  }
diff --git a/pkgs/misc/vscode-extensions/theme-onelight/default.nix b/pkgs/misc/vscode-extensions/theme-onelight/default.nix
new file mode 100644
index 000000000000..f2465cbdfe95
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/theme-onelight/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, vscode-utils }:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+  buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-theme-onelight";
+      publisher = "akamud";
+      version = "2.1.0";
+      sha256 = "1dx08r35bxvmas1ai02v9r25hxadmvm1fh50grq2r4fzqxjgxkqn";
+    };
+
+    meta = with stdenv.lib; {
+      description = ''
+        VSCode Theme based on Atom's One Light theme.
+      '';
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        garbas
+      ];
+    };
+  }
diff --git a/pkgs/misc/vscode-extensions/vim/default.nix b/pkgs/misc/vscode-extensions/vim/default.nix
new file mode 100644
index 000000000000..e0bf11396c99
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/vim/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, vscode-utils }:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+  buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vim";
+      publisher = "vscodevim";
+      version = "0.16.14";
+      sha256 = "0b8d3sj3754l3bwcb5cdn2z4z0nv6vj2vvaiyhrjhrc978zw7mby";
+    };
+
+    meta = with stdenv.lib; {
+      description = ''
+        Vim emulation for Visual Studio Code
+      '';
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        garbas
+      ];
+    };
+  }
