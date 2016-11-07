From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vim*: fix :Man a bit
Date: Mon, 07 Nov 2016 15:44:03 +0000
Message-ID: <20237.patch.996d8ddd9907@nixpkgs.nixlore.dev>
In-Reply-To: <20237@nixpkgs.nixlore.dev>
References: <20237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20237/commits/996d8ddd9907433b93b13f518abb0a6f36fa248e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix       | 7 +++++++
 pkgs/applications/editors/vim/configurable.nix | 2 +-
 pkgs/applications/editors/vim/default.nix      | 2 +-
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 7ceca4a89024..c91df72f18c7 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -13,6 +13,13 @@ rec {
 
   hardeningDisable = [ "fortify" ];
 
+  postPatch =
+    # Use man from $PATH; escape sequences are still problematic.
+    ''
+      substituteInPlace runtime/ftplugin/man.vim \
+        --replace "/usr/bin/man " "man "
+    '';
+
   meta = with lib; {
     description = "The most popular clone of the VI editor";
     homepage    = http://www.vim.org;
diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index 793f554970f3..d0a0c63d9d06 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -46,7 +46,7 @@ composableDerivation {
 
     name = "vim_configurable-${version}";
 
-    inherit (common) version hardeningDisable enableParallelBuilding meta;
+    inherit (common) version postPatch hardeningDisable enableParallelBuilding meta;
 
     src = builtins.getAttr source {
       "default" = common.src; # latest release
diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index cf84609921e5..8c9a725ddd66 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -14,7 +14,7 @@ in
 stdenv.mkDerivation rec {
   name = "vim-${version}";
 
-  inherit (common) version src hardeningDisable enableParallelBuilding meta;
+  inherit (common) version src postPatch hardeningDisable enableParallelBuilding meta;
 
   buildInputs = [ ncurses pkgconfig ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ Carbon Cocoa ];
