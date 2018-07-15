From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] breakpad: init at 2018-07-06
Date: Sun, 15 Jul 2018 17:20:01 +0000
Message-ID: <43572.patch.a7f5b2ac7890@nixpkgs.nixlore.dev>
In-Reply-To: <43572@nixpkgs.nixlore.dev>
References: <43572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43572/commits/a7f5b2ac7890cd3236dac6abffad198e2a30acc4
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8bd10a17c6c811b423126af1d3dc37aa82a7c131 and updates
breakpad sources.
---
 .../libraries/breakpad/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/breakpad/default.nix

diff --git a/pkgs/development/libraries/breakpad/default.nix b/pkgs/development/libraries/breakpad/default.nix
new file mode 100644
index 000000000000..05cfea82ebf7
--- /dev/null
+++ b/pkgs/development/libraries/breakpad/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit }:
+
+stdenv.mkDerivation {
+  name = "breakpad-2018-07-06";
+  
+  src = fetchgit {
+    url = "https://chromium.googlesource.com/breakpad/breakpad";
+    rev = "89e7a8615f3d39c802ce27c21ce62646f10291ef";
+    sha256 = "088x3jq5snyqk16fshppncm71ki68c5sj6fpd87rb8zkp1nb0dy9";
+  };
+
+  breakpad_lss = fetchgit {
+    url = "https://chromium.googlesource.com/linux-syscall-support";
+    rev = "a89bf7903f3169e6bc7b8efc10a73a7571de21cf";
+    sha256 = "0mrahl4d2jn6ngnpj9jd5818fdvs5sgnmv1c591w0rhma7qfmcvx";
+  };
+
+  enableParallelBuilding = true;
+
+  prePatch = ''
+    cp -r $breakpad_lss src/third_party/lss
+    chmod +w -R src/third_party/lss
+  '';
+
+  meta = {
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 097a4c64eb37..1f1d0cc769e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8813,6 +8813,8 @@ with pkgs;
 
   box2d = callPackage ../development/libraries/box2d { };
 
+  breakpad = callPackage ../development/libraries/breakpad { };
+
   buddy = callPackage ../development/libraries/buddy { };
 
   bulletml = callPackage ../development/libraries/bulletml { };
