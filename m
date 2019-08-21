From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-test: Allow overriding kernel packages
Date: Wed, 21 Aug 2019 13:53:49 +0000
Message-ID: <67203.patch.5c3baf3674f7@nixpkgs.nixlore.dev>
In-Reply-To: <67203@nixpkgs.nixlore.dev>
References: <67203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67203/commits/5c3baf3674f7fdfab0c4a4961c6777930b773284
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index d7a08268e984..73ad40f79d59 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -1,5 +1,5 @@
 { system ? builtins.currentSystem,
-  config ? {},
+  config ? { boot.kernelPackages = pkgs.linuxPackages_latest; },
   pkgs ? import ../.. { inherit system config; }
 }:
 
@@ -10,7 +10,7 @@ let
   makeTest = import ./make-test.nix;
 
   makeZfsTest = name:
-    { kernelPackage ? pkgs.linuxPackages_latest
+    { kernelPackage ? config.boot.kernelPackages
     , enableUnstable ? false
     , extraTest ? ""
     }:
