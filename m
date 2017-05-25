From: "Nicolas Mattia" <nicolas@nmattia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stutter: init at 0.1.0.1
Date: Thu, 25 May 2017 20:17:47 +0000
Message-ID: <26097.patch.64ca1d245a8e@nixpkgs.nixlore.dev>
In-Reply-To: <26097@nixpkgs.nixlore.dev>
References: <26097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26097/commits/64ca1d245a8e80dc7653ee49944c5a476ec68c08
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the stutter string generator to all-packages and update the
hackage indices for dependencies.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                       | 4 ++++
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ff0890b4bff0..99cfde8992f3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -171519,8 +171519,8 @@ self: {
     ({ mkDerivation, base, pandoc, process }:
      mkDerivation {
        pname = "snipcheck";
-       version = "0.1.0.0";
-       sha256 = "0v44p82sn9kaflr3sa1jk0wlmxwl49zj709p8rjyxfk0hxq9g40k";
+       version = "0.1.0.1";
+       sha256 = "1kc3yzah4xss479lhzyb083qm0sfnkix7h03pd4da35i1q30k0w0";
        libraryHaskellDepends = [ base pandoc process ];
        homepage = "https://github.com/nmattia/snipcheck#readme";
        description = "Markdown tester";
@@ -177204,8 +177204,8 @@ self: {
      }:
      mkDerivation {
        pname = "stutter";
-       version = "0.1.0.0";
-       sha256 = "04fal5j1mdgpn5w4vh4gw4jb20j8jh3clsiz82llc392h5c8w0x3";
+       version = "0.1.0.1";
+       sha256 = "1s3bwwylbf7mcjzpnl8681aaw92q8kcyp074gns5cazsi0slfzl4";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f033de3b8f6..f2df2e30fc5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4202,6 +4202,10 @@ with pkgs;
 
   stunnel = callPackage ../tools/networking/stunnel { };
 
+  stutter = haskell.lib.overrideCabal (haskell.lib.justStaticExecutables haskellPackages.stutter) (drv: {
+    preCheck = "export PATH=dist/build/stutter:$PATH";
+  });
+
   strongswan = callPackage ../tools/networking/strongswan { };
 
   strongswanTNC = callPackage ../tools/networking/strongswan { enableTNC=true; };
