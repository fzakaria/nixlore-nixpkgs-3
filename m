From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/neovim: add user documentation
Date: Tue, 29 Dec 2026 15:49:03 +0000
Message-ID: <608981.patch.16ae8f9bbd09@nixpkgs.nixlore.dev>
In-Reply-To: <608981@nixpkgs.nixlore.dev>
References: <608981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608981/commits/16ae8f9bbd095b424239881372aa83deba3849d8
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/neovim.section.md    |  2 +
 .../manual/configuration/neovim.section.md    | 82 +++++++++++++++++++
 nixos/doc/manual/nav.json                     |  4 +
 nixos/doc/manual/redirects.json               | 12 +++
 4 files changed, 100 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/neovim.section.md

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index e333f2f2f986..351b560bba39 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -1,5 +1,7 @@
 # Neovim {#neovim}
 
+*This section documents on packaging Neovim plugins and the lower-level neovim derivation. For info on how to set up and configure Neovim for regular use, see the [Neovim section of the NixOS manual](https://nixos.org/manual/nixos/unstable/#sec-neovim)*
+
 Install `neovim-unwrapped` to get a bare-bones Neovim to configure imperatively.
 This is the closest to what you encounter on other distributions.
 
diff --git a/nixos/doc/manual/configuration/neovim.section.md b/nixos/doc/manual/configuration/neovim.section.md
new file mode 100644
index 000000000000..e2f05aff7a3c
--- /dev/null
+++ b/nixos/doc/manual/configuration/neovim.section.md
@@ -0,0 +1,82 @@
+# Neovim {#sec-neovim}
+
+*This section documents how to configure Neovim as a user. For information on how to package plugins and lower-level details, see the [Neovim section of the Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#neovim).*
+
+## Install Neovim {#sec-neovim-install}
+
+Neovim is best managed through its [`programs.neovim` options](https://search.nixos.org/options?query=neovim&type=options)
+
+In its minimal form:
+```nix
+{
+  programs.neovim.enable = true;
+}
+```
+
+Additional commonly useful options:
+```nix
+{
+  programs.neovim = {
+    # Make neovim the default editor on the system by setting $EDITOR.
+    defaultEditor = true;
+    # Add aliases for vi and vim.
+    viAlias = true;
+    vimAlias = true;
+  };
+}
+```
+
+Do note that enabling Neovim via the options will cause any existing configuration in your home directory (`~/.config/nvim/init.vim`) to be ignored.
+
+## Configure Neovim {#sec-neovim-configure}
+Neovim can be configured with either VimScript or Lua.
+
+```nix
+{
+  programs.neovim = {
+    # Customization
+    configure.customRC = ''
+      " custom configuration as VimScript
+    '';
+    configure.customLuaRC = ''
+      -- custom configuration as Lua
+    '';
+  };
+}
+```
+
+Tip: use `lib.fileContents` to keep your VimScript or Lua neatly in a separate file:
+```nix
+{ lib, ... }:
+{
+  programs.neovim.configure.customLuaRC = lib.fileContents ./neovim.lua;
+}
+```
+
+### Installing Neovim plugins {#sec-neovim-plugins}
+Vim and Neovim plugins alike are packaged in the [`vimPlugins`](https://search.nixos.org/packages?query=vimplugins) package set.
+
+Plugins can be added as follows. The example adds treesitter and a file tree:
+
+```nix
+{ pkgs, ... }:
+{
+  programs.neovim = {
+    configure = {
+      packages.myNeovim.start = with pkgs.vimPlugins; [
+        nvim-treesitter.withAllGrammars
+        nvim-tree-lua
+      ];
+    };
+  };
+}
+```
+
+Plugins added here are loaded and known to Neovim. But they may still require initialization, depending on the plugin. For example, initialize the `nvim-tree-lua` like so:
+```lua
+require('nvim-tree').setup()
+```
+
+The respective initialization of each plugin is out of scope of this manual, please refer to the documentation of the upstream plugin.
+
+See the plugin's upstream documentation for its setup options.
diff --git a/nixos/doc/manual/nav.json b/nixos/doc/manual/nav.json
index d956c6028d5a..d8e32351a3e1 100644
--- a/nixos/doc/manual/nav.json
+++ b/nixos/doc/manual/nav.json
@@ -326,6 +326,10 @@
           "id": "subversion",
           "file": "configuration/subversion.chapter.md"
         },
+        {
+          "id": "neovim",
+          "file": "configuration/neovim.section.md"
+        },
         {
           "id": "mattermost",
           "file": "configuration/mattermost.chapter.md"
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 108aa88b9b35..573983b3ab30 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -861,6 +861,18 @@
   "sec-gpu-accel-common-issues-mixing-nixpkgs": [
     "index.html#sec-gpu-accel-common-issues-mixing-nixpkgs"
   ],
+  "sec-neovim": [
+    "index.html#sec-neovim"
+  ],
+  "sec-neovim-install": [
+    "index.html#sec-neovim-install"
+  ],
+  "sec-neovim-configure": [
+    "index.html#sec-neovim-configure"
+  ],
+  "sec-neovim-plugins": [
+    "index.html#sec-neovim-plugins"
+  ],
   "sec-xfce": [
     "index.html#sec-xfce"
   ],
