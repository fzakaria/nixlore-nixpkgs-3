From: "Raitis Veinbahs" <veinbahs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ruby: export generic builder
Date: Tue, 12 Feb 2019 12:11:53 +0000
Message-ID: <55636.patch.b7b4c44177e7@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636/commits/b7b4c44177e7f8957d2a111bf37daa3ab8cd4747
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow building any ruby, like ruby-build does.
---
 pkgs/development/interpreters/ruby/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 2a2392011d13..cbe2abbf997e 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -97,7 +97,7 @@ let
           (import ./patchsets.nix {
             inherit patchSet useRailsExpress ops;
             patchLevel = ver.patchLevel;
-          })."${ver.majMinTiny}";
+          })."${ver.majMinTiny}" or [];
 
         postUnpack = ''
           cp -r ${unpackdir rubygemsSrc} ${sourceRoot}/rubygems
@@ -198,6 +198,10 @@ let
     ) args; in self;
 
 in {
+  mkRuby = { version, ... } @ args: generic (args // {
+    version = builtins.foldl' (a: b: a b) rubyVersion version;
+  });
+
   ruby_2_3 = generic {
     version = rubyVersion "2" "3" "8" "";
     sha256 = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c8024c49558..6bc971da861a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8083,6 +8083,7 @@ in
     inherit (darwin) libiconv libobjc libunwind;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   })
+    mkRuby
     ruby_2_3
     ruby_2_4
     ruby_2_5
