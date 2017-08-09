From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/environment: revert custom alias merge function
Date: Wed, 09 Aug 2017 13:03:08 +0000
Message-ID: <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
In-Reply-To: <28072@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072/commits/d0511d2428896fd263f8ae275f9c1a938000f9fc
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added some documentation and a better example expression.
---
 nixos/modules/config/shells-environment.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 16f0916c9bcc..3af1c0ba0b70 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -106,22 +106,29 @@ in
       type = types.lines;
     };
 
-    environment.shellAliases = mkOption rec {
+    environment.shellAliases = mkOption {
       default = {
         ls = "ls --color=tty";
         ll = "ls -l";
         l  = "ls -alh";
       };
-      example = { ll = "ls -l"; };
+      example = { gst = "git status"; };
       description = ''
         An attribute set that maps aliases (the top level attribute names in
         this option) to command strings or directly to build outputs. The
         aliases are added to all users' shells.
+
+        <note><para>
+        The defaults are there only as a suggestion and disappear when any alias is set.
+        To include the default aliases in your configuration use:
+        <code>
+        environment.shellAliases = {
+          gst = "git status";
+        } // options.environment.shellAliases.default;
+        </code>
+        </para></note>
       '';
-      type = types.attrs // {
-        # merge aliases defined by the user and the defaults
-        merge = loc: defs: default // types.attrs.merge loc defs;
-      };
+      type = types.attrs;
     };
 
     environment.binsh = mkOption {
