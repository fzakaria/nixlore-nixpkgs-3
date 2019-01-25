From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gcj: fix build on Darwin
Date: Fri, 25 Jan 2019 12:42:49 +0000
Message-ID: <54573.patch.0a553ad433b4@nixpkgs.nixlore.dev>
In-Reply-To: <54573@nixpkgs.nixlore.dev>
References: <54573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54573/commits/0a553ad433b4e6c91c3a3b97f97492fca28afa98
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially addresses https://github.com/NixOS/nixpkgs/issues/29715.
---
 pkgs/top-level/all-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26cef643ba6e..56ccae1b5573 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6926,7 +6926,7 @@ in
   });
 
   gcj = gcj6;
-  gcj6 = wrapCC (gcc6.cc.override {
+  gcj6 = wrapCC ((gcc6.cc.override {
     name = "gcj";
     langJava = true;
     langFortran = false;
@@ -6935,7 +6935,9 @@ in
     profiledCompiler = false;
     inherit zip unzip zlib boehmgc gettext pkgconfig perl;
     inherit (gnome2) libart_lgpl;
-  });
+  }).overrideAttrs (oldAttrs: {
+    strictDeps = stdenv.isDarwin;
+  }));
 
   gnu-smalltalk = callPackage ../development/compilers/gnu-smalltalk {
     emacsSupport = config.emacsSupport or false;
