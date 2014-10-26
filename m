From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/71] WIP
Date: Sun, 26 Oct 2014 20:11:16 +0000
Message-ID: <4677.patch.3b59fbd6083f@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/3b59fbd6083f50ec3723439b549c608bfc6d8009
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundix.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/interpreters/ruby/bundix.nix

diff --git a/pkgs/development/interpreters/ruby/bundix.nix b/pkgs/development/interpreters/ruby/bundix.nix
new file mode 100644
index 000000000000..b4cc4bbb31f5
--- /dev/null
+++ b/pkgs/development/interpreters/ruby/bundix.nix
@@ -0,0 +1,16 @@
+{rubyLibsWith, callPackage, lib}:
+
+{
+  loadRubyEnv = path: config:
+    let
+      expr = callPackage path {};
+      ruby = config.ruby;
+      rubyLibs = rubyLibsWith ruby;
+      gems = rubyLibs.importGems expr.gemset config.gemOverrides;
+    in {
+      inherit ruby; # TODO: Set ruby using expr.rubyVersion if not given.
+      gemPath = map (drv: "${drv}/${ruby.gemPath}") (
+        builtins.filter (value: lib.isDerivation value) (lib.attrValues gems)
+      );
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90ce4bf65552..e85d18f01edf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4045,10 +4045,14 @@ let
   ruby_2_0 = ruby_2_0_0;
   ruby_2_1 = ruby_2_1_3;
 
-  rubyLibsWith = myruby: callPackage ../development/interpreters/ruby/gems.nix {
-    ruby = myruby;
+  rubyLibsWith = ruby: callPackage ../development/interpreters/ruby/gems.nix {
+    inherit ruby;
   };
 
+  loadRubyEnv = (callPackage ../development/interpreters/ruby/bundix.nix {
+    inherit rubyLibsWith;
+  }).loadRubyEnv;
+
   rubyLibs_1_8_7 = rubyLibsWith ruby_1_8_7;
   rubyLibs_1_9_3 = rubyLibsWith ruby_1_9_3;
   rubyLibs_2_0_0 = rubyLibsWith ruby_2_0_0;
