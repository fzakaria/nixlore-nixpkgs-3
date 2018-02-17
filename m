From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn: include full source and yarnpkg binary
Date: Sat, 17 Feb 2018 00:45:03 +0000
Message-ID: <35063.patch.b214b7ef5ec7@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063/commits/b214b7ef5ec7aded923b7f5621233dd95495beb1
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v6.nix | 10 +++++++
 .../node-packages/node-packages-v6.nix        |  6 ++---
 pkgs/development/tools/yarn/default.nix       | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 14 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/tools/yarn/default.nix

diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
index 2be09eb16324..179a96222779 100644
--- a/pkgs/development/node-packages/default-v6.nix
+++ b/pkgs/development/node-packages/default-v6.nix
@@ -44,6 +44,16 @@ nodePackages // {
     dontNpmInstall = true; # We face an error with underscore not found, but the package will work fine if we ignore this.
   });
 
+  yarn = nodePackages.yarn.overrideAttrs (oldAttrs: {
+    src = pkgs.fetchFromGitHub {
+      owner = "yarnpkg";
+      repo = "yarn";
+      rev = "v${oldAttrs.version}";
+      sha256 = "1h1qcgyx53hxkmg1z34k9b8gc3w0l670mb3jgmqlcbs6vjlqxbr8";
+      fetchSubmodules = true; # Force fetchgit to get the actual source
+    };
+  });
+
   npm2nix = nodePackages."npm2nix-git://github.com/NixOS/npm2nix.git#5.12.0".override {
     postInstall = "npm run-script prepublish";
   };
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
index e5d9ff18eb0d..8209900bdf4c 100644
--- a/pkgs/development/node-packages/node-packages-v6.nix
+++ b/pkgs/development/node-packages/node-packages-v6.nix
@@ -45233,10 +45233,10 @@ in
   yarn = nodeEnv.buildNodePackage {
     name = "yarn";
     packageName = "yarn";
-    version = "1.5.1";
+    version = "1.6.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/yarn/-/yarn-1.5.1.tgz";
-      sha1 = "e8680360e832ac89521eb80dad3a7bc27a40bab4";
+      url = "https://registry.npmjs.org/yarn/-/yarn-1.6.0.tgz";
+      sha1 = "9dfyapqmjm6yfp3hxhwps8ywhrwnzv4w";
     };
     buildInputs = globalBuildInputs;
     meta = {
diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
deleted file mode 100644
index eefe7dcfa74a..000000000000
--- a/pkgs/development/tools/yarn/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, nodejs, fetchzip, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  name = "yarn-${version}";
-  version = "1.6.0";
-
-  src = fetchzip {
-    url = "https://github.com/yarnpkg/yarn/releases/download/v${version}/yarn-v${version}.tar.gz";
-    sha256 = "0bblp1jy4s9y5rpcqn40w61qwsmxr342xkcn7ykk88i7sng2cgfw";
-  };
-
-  buildInputs = [makeWrapper nodejs];
-
-  installPhase = ''
-    mkdir -p $out/{bin,libexec/yarn/}
-    cp -R . $out/libexec/yarn
-    makeWrapper $out/libexec/yarn/bin/yarn.js $out/bin/yarn
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://yarnpkg.com/;
-    description = "Fast, reliable, and secure dependency management for javascript";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.offline ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d71cadb31b3..e7ae5f510604 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5789,7 +5789,7 @@ with pkgs;
 
   yaft = callPackage ../applications/misc/yaft { };
 
-  yarn = callPackage ../development/tools/yarn  { };
+  yarn = nodePackages.yarn;
 
   yarn2nix = callPackage ../development/tools/yarn2nix { };
   inherit (yarn2nix) mkYarnPackage;
