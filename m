From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add buildExternalNixExpression
Date: Fri, 24 Oct 2014 19:33:16 +0000
Message-ID: <4657.patch.e3ee56e2fece@nixpkgs.nixlore.dev>
In-Reply-To: <4657@nixpkgs.nixlore.dev>
References: <4657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4657/commits/e3ee56e2feceb0a5a288929fedf070a98a550221
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is for building (external) packages that contain a
default.nix file in their sources.

Example usage:

  project-name = buildExternalNixExpression {
    src = fetchurl { ... };
  };
---
 .../build-external-nix-expression/default.nix   | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/build-support/build-external-nix-expression/default.nix

diff --git a/pkgs/build-support/build-external-nix-expression/default.nix b/pkgs/build-support/build-external-nix-expression/default.nix
new file mode 100644
index 000000000000..b44c7c6aeb3f
--- /dev/null
+++ b/pkgs/build-support/build-external-nix-expression/default.nix
@@ -0,0 +1,17 @@
+{ pkgs }: /* nix package collection attrset */
+
+{ src /* result of fetchurl/fetchgit/... */
+, nixExpressionFile ? "./default.nix"
+}:
+
+with pkgs;
+
+let
+  unpack = src: runCommand "unpacked-source" { inherit src; } ''
+    mkdir -p "$out"
+    unpackPhase
+    cp -r "$sourceRoot"/* "$sourceRoot"/.[!.]* "$sourceRoot"/..?* "$out"
+  '';
+  nixExpressionFile_ = (unpack src) + "/" + nixExpressionFile;
+in
+callPackage nixExpressionFile_ { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c644dbd72bf..6bac00b35b67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -261,6 +261,8 @@ let
     inherit (pkgs) runCommand perl;
   };
 
+  buildExternalNixExpression = callPackage ../build-support/build-external-nix-expression/default.nix { };
+
   buildFHSChrootEnv = import ../build-support/build-fhs-chrootenv {
     inherit buildEnv system;
     inherit stdenv glibc glibc_multi glibcLocales;
