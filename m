From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.getopts: init at 1.0.0
Date: Sat, 18 Jan 2025 19:49:25 +0000
Message-ID: <374877.patch.300565847284@nixpkgs.nixlore.dev>
In-Reply-To: <374877@nixpkgs.nixlore.dev>
References: <374877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374877/commits/300565847284d323301117a723e1dc5d13b0150b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also resort the file.
---
 pkgs/shells/fish/plugins/default.nix | 18 ++++++++++--------
 pkgs/shells/fish/plugins/getopts.nix | 24 ++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/shells/fish/plugins/getopts.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index cc62f7e0adff..60d527714457 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -18,17 +18,17 @@ lib.makeScope newScope (
 
     bang-bang = callPackage ./bang-bang.nix { };
 
+    bass = callPackage ./bass.nix { };
+
     bobthefish = callPackage ./bobthefish.nix { };
 
     bobthefisher = callPackage ./bobthefisher.nix { };
 
     buildFishPlugin = callPackage ./build-fish-plugin.nix { };
 
-    colored-man-pages = callPackage ./colored-man-pages.nix { };
-
     clownfish = callPackage ./clownfish.nix { };
 
-    bass = callPackage ./bass.nix { };
+    colored-man-pages = callPackage ./colored-man-pages.nix { };
 
     done = callPackage ./done.nix { };
 
@@ -36,17 +36,17 @@ lib.makeScope newScope (
 
     fifc = callPackage ./fifc.nix { };
 
-    fishbang = callPackage ./fishbang.nix { };
-
     fish-bd = callPackage ./fish-bd.nix { };
 
+    fish-you-should-use = callPackage ./fish-you-should-use.nix { };
+
+    fishbang = callPackage ./fishbang.nix { };
+
     # Fishtape 2.x and 3.x aren't compatible,
     # but both versions are used in the tests of different other plugins.
     fishtape = callPackage ./fishtape.nix { };
     fishtape_3 = callPackage ./fishtape_3.nix { };
 
-    fish-you-should-use = callPackage ./fish-you-should-use.nix { };
-
     foreign-env = callPackage ./foreign-env { };
 
     forgit = callPackage ./forgit.nix { };
@@ -55,10 +55,12 @@ lib.makeScope newScope (
 
     fzf-fish = callPackage ./fzf-fish.nix { };
 
-    github-copilot-cli-fish = callPackage ./github-copilot-cli-fish.nix { };
+    getopts = callPackage ./getopts.nix { };
 
     git-abbr = callPackage ./git-abbr.nix { };
 
+    github-copilot-cli-fish = callPackage ./github-copilot-cli-fish.nix { };
+
     grc = callPackage ./grc.nix { };
 
     gruvbox = callPackage ./gruvbox.nix { };
diff --git a/pkgs/shells/fish/plugins/getopts.nix b/pkgs/shells/fish/plugins/getopts.nix
new file mode 100644
index 000000000000..2cb0effd640b
--- /dev/null
+++ b/pkgs/shells/fish/plugins/getopts.nix
@@ -0,0 +1,24 @@
+{
+  buildFishPlugin,
+  lib,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "getopts";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "getopts.fish";
+    rev = "4b74206725c3e11d739675dc2bb84c77d893e901";
+    sha256 = "sha256-9hRFBmjrCgIUNHuOJZvOufyLsfreJfkeS6XDcCPesvw=";
+  };
+
+  meta = {
+    description = "Parse CLI options in fish";
+    homepage = "https://github.com/jorgebucaran/getopts.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ llakala ];
+    platforms = lib.platforms.all;
+  };
+}
