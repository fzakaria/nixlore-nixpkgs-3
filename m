From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] weechat: Add plugin to config only if it is used
Date: Tue, 03 Apr 2018 13:35:23 +0000
Message-ID: <38393.patch.7d9b4c4b2388@nixpkgs.nixlore.dev>
In-Reply-To: <38393@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393/commits/7d9b4c4b23882535a3551cfcbdf4b621c8e23d42
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it wasn't possible to build weechat without python support as
the `weechat.python` attribute was used in the config'
---
 .../networking/irc/weechat/default.nix        | 43 ++++++++++++-------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index cfed44c997ae..43eafa860d22 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -83,25 +83,36 @@ in if configure == null then weechat else
     config = configure {
       availablePlugins = let
           simplePlugin = name: {pluginFile = "${weechat.${name}}/lib/weechat/plugins/${name}.so";};
-        in rec {
-          python = {
-            pluginFile = "${weechat.python}/lib/weechat/plugins/python.so";
-            withPackages = pkgsFun: (python // {
+        in
+          lib.optionalAttrs pythonSupport {
+            python = {
+              pluginFile = "${weechat.python}/lib/weechat/plugins/python.so";
+              withPackages = pkgsFun: (python // {
+                extraEnv = ''
+                  export PYTHONHOME="${pythonPackages.python.withPackages pkgsFun}"
+                '';
+              });
+            };
+          } //
+          lib.optionalAttrs perlSupport {
+            perl = (simplePlugin "perl") // {
               extraEnv = ''
-                export PYTHONHOME="${pythonPackages.python.withPackages pkgsFun}"
+                export PATH="${perlInterpreter}/bin:$PATH"
               '';
-            });
+            };
+          } //
+          lib.optionalAttrs tclSupport {
+            tcl = simplePlugin "tcl";
+          } //
+          lib.optionalAttrs rubySupport {
+            ruby = simplePlugin "ruby";
+          } //
+          lib.optionalAttrs guileSupport {
+            guile = simplePlugin "guile";
+          } //
+          lib.optionalAttrs luaSupport {
+            lua = simplePlugin "lua";
           };
-          perl = (simplePlugin "perl") // {
-            extraEnv = ''
-              export PATH="${perlInterpreter}/bin:$PATH"
-            '';
-          };
-          tcl = simplePlugin "tcl";
-          ruby = simplePlugin "ruby";
-          guile = simplePlugin "guile";
-          lua = simplePlugin "lua";
-        };
       };
 
     inherit (config) plugins;
