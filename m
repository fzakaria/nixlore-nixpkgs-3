From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] refactor: moved derivation to git-and-tools folder.
Date: Sun, 22 Sep 2019 01:09:37 +0000
Message-ID: <69233.patch.b8952db4cf0d@nixpkgs.nixlore.dev>
In-Reply-To: <69233@nixpkgs.nixlore.dev>
References: <69233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69233/commits/b8952db4cf0dc9ebb06b5d50af23578874f04ac2
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/default.nix                 |  2 ++
 .../git-and-tools/lefthook/default.nix        | 22 +++++++++++++++++++
 .../version-control/lefthook/default.nix      | 22 -------------------
 pkgs/top-level/all-packages.nix               |  5 ++---
 4 files changed, 26 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/lefthook/default.nix
 delete mode 100644 pkgs/development/tools/version-control/lefthook/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index e64254ed29f1..a0f39bad3639 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -147,6 +147,8 @@ let
 
   lab = callPackage ./lab { };
 
+  lefthook = callPackage ./lefthook { };
+
   pre-commit = pkgs.python3Packages.toPythonApplication pkgs.python3Packages.pre-commit;
 
   pass-git-helper = python3Packages.callPackage ./pass-git-helper { };
diff --git a/pkgs/applications/version-management/git-and-tools/lefthook/default.nix b/pkgs/applications/version-management/git-and-tools/lefthook/default.nix
new file mode 100644
index 000000000000..04ba4c7c48fd
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/lefthook/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "lefthook";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "Arkweid";
+    repo = "lefthook";
+    sha256 = "01zvlw2yyxjg92d1qag1b42kc2kd68h4fmrv9y6ar7z0rw3p9a5d";
+  };
+
+  modSha256 = "0mjhw778x40c2plmjlkiry4rwvr9xkz65b88a61j86liv2plbmq2";
+
+  meta = with stdenv.lib; {
+    description = "Fast and powerful Git hooks manager for any type of projects";
+    homepage = "https://github.com/Arkweid/lefthook";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rencire ];
+  };
+}
diff --git a/pkgs/development/tools/version-control/lefthook/default.nix b/pkgs/development/tools/version-control/lefthook/default.nix
deleted file mode 100644
index 04ba4c7c48fd..000000000000
--- a/pkgs/development/tools/version-control/lefthook/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "lefthook";
-  version = "0.6.3";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "Arkweid";
-    repo = "lefthook";
-    sha256 = "01zvlw2yyxjg92d1qag1b42kc2kd68h4fmrv9y6ar7z0rw3p9a5d";
-  };
-
-  modSha256 = "0mjhw778x40c2plmjlkiry4rwvr9xkz65b88a61j86liv2plbmq2";
-
-  meta = with stdenv.lib; {
-    description = "Fast and powerful Git hooks manager for any type of projects";
-    homepage = "https://github.com/Arkweid/lefthook";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rencire ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 292025cb91b4..4f4e12fdd444 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4225,6 +4225,8 @@ in
 
   lbreakout2 = callPackage ../games/lbreakout2 { };
 
+  lefthook = gitAndTools.lefthook;
+
   lego = callPackage ../tools/admin/lego { };
 
   leocad = callPackage ../applications/graphics/leocad { };
@@ -10227,9 +10229,6 @@ in
 
   nsis = callPackage ../development/tools/nsis { };
 
-  ### DEVELOPMENT / TOOLS / VERSION CONTROL
-  lefthook = callPackage ../development/tools/version-control/lefthook {};
-
   ### DEVELOPMENT / LIBRARIES
 
   a52dec = callPackage ../development/libraries/a52dec { };
