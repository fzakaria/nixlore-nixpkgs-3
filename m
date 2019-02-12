From: "Raitis Veinbahs" <veinbahs+nixpkgs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ruby: inline ruby patches file list, rm patchsets.nix
Date: Tue, 12 Feb 2019 12:11:54 +0000
Message-ID: <55636.patch.631ec4c34c19@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636/commits/631ec4c34c19c878c65df8abd1c3e378aee0d7ab
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/ruby/default.nix | 24 ++++++++++++++-----
 .../interpreters/ruby/patchsets.nix           | 21 ----------------
 2 files changed, 18 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/interpreters/ruby/patchsets.nix

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index cbe2abbf997e..cdc345cd5722 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -29,7 +29,7 @@ let
     then "$out/bin/ruby"
     else "${buildPackages.ruby}/bin/ruby";
 
-  generic = { version, sha256 }: let
+  generic = { version, sha256, patches ? [] }: let
     ver = version;
     tag = ver.gitTag;
     atLeast25 = lib.versionAtLeast ver.majMin "2.5";
@@ -93,11 +93,7 @@ let
 
         enableParallelBuilding = true;
 
-        patches =
-          (import ./patchsets.nix {
-            inherit patchSet useRailsExpress ops;
-            patchLevel = ver.patchLevel;
-          })."${ver.majMinTiny}" or [];
+        inherit patches;
 
         postUnpack = ''
           cp -r ${unpackdir rubygemsSrc} ${sourceRoot}/rubygems
@@ -208,6 +204,11 @@ in {
       src = "1gwsqmrhpx1wanrfvrsj3j76rv888zh7jag2si2r14qf8ihns0dm";
       git = "0158fg1sx6l6applbq0831kl8kzx5jacfl9lfg0shfzicmjlys3f";
     };
+    patches = [
+      "${patchSet}/patches/ruby/2.3/head/railsexpress/01-skip-broken-tests.patch"
+      "${patchSet}/patches/ruby/2.3/head/railsexpress/02-improve-gc-stats.patch"
+      "${patchSet}/patches/ruby/2.3/head/railsexpress/03-display-more-detailed-stack-trace.patch"
+    ];
   };
 
   ruby_2_4 = generic {
@@ -216,6 +217,11 @@ in {
       src = "162izk7c72y73vmdgcbsh8kqihrbm65xvp53r1s139pzwqd78dv7";
       git = "181za4h6bd2bkyzyknxc18i5gq0pnqag60ybc17p0ixw3q7pdj43";
     };
+    patches = [
+      "${patchSet}/patches/ruby/2.4/head/railsexpress/01-skip-broken-tests.patch"
+      "${patchSet}/patches/ruby/2.4/head/railsexpress/02-improve-gc-stats.patch"
+      "${patchSet}/patches/ruby/2.4/head/railsexpress/03-display-more-detailed-stack-trace.patch"
+    ];
   };
 
   ruby_2_5 = generic {
@@ -224,6 +230,11 @@ in {
       src = "0v4442aqqlzxwc792kbkfs2k61qg97r680is6gx20z63a8wd0a4q";
       git = "0r9mgvqk6gj8pc9q6qmy7j2kbln7drc8wy67sb2ij8ciclcw9nn2";
     };
+    patches = [
+      "${patchSet}/patches/ruby/2.5/head/railsexpress/01-fix-broken-tests-caused-by-ad.patch"
+      "${patchSet}/patches/ruby/2.5/head/railsexpress/02-improve-gc-stats.patch"
+      "${patchSet}/patches/ruby/2.5/head/railsexpress/03-more-detailed-stacktrace.patch"
+    ];
   };
 
   ruby_2_6 = generic {
@@ -232,5 +243,6 @@ in {
       src = "1f0w37jz2ryvlx260rw3s3wl0wg7dkzphb54lpvrqg90pfvly0hp";
       git = "07gp7df1izw9rdbp9ciw4q5kq8icx3zd5w1xrhwsw0dfbsmmnsrj";
     };
+    # no Rails Express patchset yet (2019-01-30)
   };
 }
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
deleted file mode 100644
index fae76c706121..000000000000
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ patchSet, useRailsExpress, ops, patchLevel }:
-
-rec {
-  "2.3.8" = ops useRailsExpress [
-    "${patchSet}/patches/ruby/2.3/head/railsexpress/01-skip-broken-tests.patch"
-    "${patchSet}/patches/ruby/2.3/head/railsexpress/02-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/2.3/head/railsexpress/03-display-more-detailed-stack-trace.patch"
-  ];
-  "2.4.5" = ops useRailsExpress [
-    "${patchSet}/patches/ruby/2.4/head/railsexpress/01-skip-broken-tests.patch"
-    "${patchSet}/patches/ruby/2.4/head/railsexpress/02-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/2.4/head/railsexpress/03-display-more-detailed-stack-trace.patch"
-  ];
-  "2.5.3" = ops useRailsExpress [
-    "${patchSet}/patches/ruby/2.5/head/railsexpress/01-fix-broken-tests-caused-by-ad.patch"
-    "${patchSet}/patches/ruby/2.5/head/railsexpress/02-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/2.5/head/railsexpress/03-more-detailed-stacktrace.patch"
-  ];
-  "2.6.1" = ops useRailsExpress [ # no Rails Express patchset yet (2019-01-30)
-  ];
-}
