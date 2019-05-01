From: "George Lesica" <george@lesica.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Dart 2.3.0 and drop dev
Date: Wed, 01 May 2019 08:56:11 +0000
Message-ID: <60607.patch.1d310f8f166d@nixpkgs.nixlore.dev>
In-Reply-To: <60607@nixpkgs.nixlore.dev>
References: <60607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60607/commits/1d310f8f166d6536e77f04de2339237826ff5905
X-GitHub-Login: glesica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/dart/default.nix | 10 +++++++++-
 pkgs/top-level/all-packages.nix                |  3 +--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index 1da8981574f6..bd5907e541e2 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip, version ? "2.2.0" }:
+{ stdenv, fetchurl, unzip, version ? "2.3.0" }:
 
 let
 
@@ -73,6 +73,14 @@ let
       url = "${dev}/${version}/sdk/dartsdk-linux-ia32-release.zip";
       sha256 = "41cba9b8ef03c7f8d2ec3f54aedf7ac1eb7ad379871fc69d23060e94653d572e";
     };
+    "2.3.0-x86_64-linux" = fetchurl {
+      url = "${stable}/${version}/sdk/dartsdk-linux-x64-release.zip";
+      sha256 = "f2b9a2ba51ba71b025075b60dc31ccf5161c7a5a7061ed8e073efb309b718524";
+    };
+    "2.3.0-i686-linux" = fetchurl {
+      url = "${stable}/${version}/sdk/dartsdk-linux-ia32-release.zip";
+      sha256 = "b55626c0f855088c04e85fc7856012db281ea68846e9466e1cc0151c2508b432";
+    };
   };
 
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ae079d7541c..ce641b89177e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23713,9 +23713,8 @@ in
   spdlog = spdlog_1;
 
   dart = callPackage ../development/interpreters/dart { };
-  dart_stable = dart.override { version = "2.2.0"; };
+  dart_stable = dart.override { version = "2.3.0"; };
   dart_old = dart.override { version = "1.24.3"; };
-  dart_dev = dart.override { version = "2.3.0-dev.0.3"; };
 
   httrack = callPackage ../tools/backup/httrack { };
 
