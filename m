From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] buildRustPackage: allow overrides via overrideRustAttrs
Date: Sat, 09 May 2020 14:54:56 +0000
Message-ID: <87394.patch.5657d4d19025@nixpkgs.nixlore.dev>
In-Reply-To: <87394@nixpkgs.nixlore.dev>
References: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394/commits/5657d4d190250678cf95de4a18c9048a6158675d
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index d08b63dd643f..feafeeea05d0 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -31,9 +31,10 @@
       inherit cargo;
     };
 
-    buildRustPackage = callPackage ../../../build-support/rust {
-      inherit rustc cargo fetchCargoTarball;
-    };
+    buildRustPackage = lib.makeOverridableWithName "overrideRustAttrs"
+      (callPackage ../../../build-support/rust {
+        inherit rustc cargo fetchCargoTarball;
+      });
 
     rustcSrc = callPackage ./rust-src.nix {
       inherit rustc;
