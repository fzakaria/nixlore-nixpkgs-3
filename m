From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby-modules: fix gem mainProgram metadata
Date: Tue, 29 Dec 2026 04:55:56 +0000
Message-ID: <608806.patch.6952e1a3e67d@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/6952e1a3e67d65e11aec46ed819eef49a1e1e32d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 .../ruby-modules/gem-config/default.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 7a8e3b8f6a5f..6eedd17a9122 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -220,6 +220,7 @@ in
   };
 
   certified = attrs: {
+    meta.mainProgram = "certified-update";
     postInstall = ''
       installPath=$(cat $out/nix-support/gem-meta/install-path)
       rm $installPath/certs/ca-bundle.crt
@@ -246,6 +247,10 @@ in
     buildInputs = [ protobuf ];
   };
 
+  cocoapods = attrs: {
+    meta.mainProgram = "pod";
+  };
+
   cocoapods-acknowledgements = attrs: {
     dependencies = attrs.dependencies ++ [ "cocoapods" ];
   };
@@ -317,6 +322,10 @@ in
     '';
   };
 
+  "diff-lcs" = attrs: {
+    meta.mainProgram = "ldiff";
+  };
+
   digest-sha3 = attrs: {
     hardeningDisable = [ "format" ];
   };
@@ -788,6 +797,10 @@ in
     buildInputs = [ bashNonInteractive ];
   };
 
+  jmespath = attrs: {
+    meta.mainProgram = "jmespath.rb";
+  };
+
   execjs = attrs: {
     propagatedBuildInputs = [ nodejs-slim.libv8 ];
   };
@@ -1171,6 +1184,14 @@ in
     meta.mainProgram = "rspec";
   };
 
+  ruby2ruby = attrs: {
+    meta.mainProgram = "r2r_show";
+  };
+
+  ruby_parser = attrs: {
+    meta.mainProgram = "ruby_parse";
+  };
+
   ruby-libvirt = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libvirt ];
@@ -1339,6 +1360,10 @@ in
     buildInputs = [ bashNonInteractive ];
   };
 
+  syntax_tree = attrs: {
+    meta.mainProgram = "stree";
+  };
+
   syntax_tree-rbs = attrs: {
     buildInputs = [ bashNonInteractive ];
   };
