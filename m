From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rust: Refer to 0.11.nix directly in all-packages rather than use default.nix indirection
Date: Wed, 30 Jul 2014 22:26:25 +0000
Message-ID: <3412.patch.641ccec337a7@nixpkgs.nixlore.dev>
In-Reply-To: <3412@nixpkgs.nixlore.dev>
References: <3412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3412/commits/641ccec337a701d5236e67a12e97846e52a0e9a2
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/default.nix | 1 -
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/default.nix

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
deleted file mode 100644
index 6a02145c8f02..000000000000
--- a/pkgs/development/compilers/rust/default.nix
+++ /dev/null
@@ -1 +0,0 @@
-import ./0.11.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00335834aca7..8a2508158437 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3289,7 +3289,7 @@ let
 
   roadsend = callPackage ../development/compilers/roadsend { };
 
-  rust       = callPackage ../development/compilers/rust {};
+  rust       = callPackage ../development/compilers/rust/0.11.nix {};
   rustMaster = callPackage ../development/compilers/rust/head.nix {};
 
   sbclBootstrap = callPackage ../development/compilers/sbcl/bootstrap.nix {};
