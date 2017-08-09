From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/environment: make default shell aliases overridable
Date: Wed, 09 Aug 2017 13:03:07 +0000
Message-ID: <28072.patch.6002ccd9362a@nixpkgs.nixlore.dev>
In-Reply-To: <28072@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072/commits/6002ccd9362adb475dfd68f6d4df7cec0523519c
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issue [#24560](https://github.com/NixOS/nixpkgs/issues/24560)
by moving the predefined shellAliases to the `environment.shellAliases`
option definition.

I also used a custom merge function, such that the defaults only get
overridden when the user defines an alternative.
---
 nixos/modules/config/shells-environment.nix | 13 ++++++++++---
 nixos/modules/programs/shell.nix            |  6 ------
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 65f2e5d7af99..16f0916c9bcc 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -106,15 +106,22 @@ in
       type = types.lines;
     };
 
-    environment.shellAliases = mkOption {
-      default = {};
+    environment.shellAliases = mkOption rec {
+      default = {
+        ls = "ls --color=tty";
+        ll = "ls -l";
+        l  = "ls -alh";
+      };
       example = { ll = "ls -l"; };
       description = ''
         An attribute set that maps aliases (the top level attribute names in
         this option) to command strings or directly to build outputs. The
         aliases are added to all users' shells.
       '';
-      type = types.attrs; # types.attrsOf types.stringOrPath;
+      type = types.attrs // {
+        # merge aliases defined by the user and the defaults
+        merge = loc: defs: default // types.attrs.merge loc defs;
+      };
     };
 
     environment.binsh = mkOption {
diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
index d8845fd8f446..35e8147b5366 100644
--- a/nixos/modules/programs/shell.nix
+++ b/nixos/modules/programs/shell.nix
@@ -14,12 +14,6 @@ in
 
   config = {
 
-    environment.shellAliases =
-      { ls = "ls --color=tty";
-        ll = "ls -l";
-        l  = "ls -alh";
-      };
-
     environment.shellInit =
       ''
         # Set up the per-user profile.
