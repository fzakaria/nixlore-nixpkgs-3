From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-metal: 0.83.0 -> 0.84.0
Date: Fri, 18 Dec 2026 20:48:05 +0000
Message-ID: <604398.patch.51289087957f@nixpkgs.nixlore.dev>
In-Reply-To: <604398@nixpkgs.nixlore.dev>
References: <604398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604398/commits/51289087957f4f3b619fdb2c7e3285ae61aa72f2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/package.nix | 7 +++++--
 pkgs/by-name/tt/tt-metal/sfpi.nix    | 6 +++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index e3d9ffad301b..614cf0126f93 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -16,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tt-metal";
-  version = "0.83.0";
+  version = "0.84.0";
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-metal";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Gzlbi8bZ5gCjH/Ctl1XBQbR7UYpjKqpSyzPMVzYe4X4=";
+    hash = "sha256-mq/QRetrphwjgec7BgYd0CyfRS/uUvBIF0uyUB8QIRA=";
   };
 
   cpm = fetchurl {
@@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tt_metal/sfpi-info.sh tt_metal/llrt/hal/codegen
     substituteInPlace tt_metal/sfpi-info.sh \
       --replace-fail 'sfpi_arch=$(uname -m)' $'sfpi_dist=debian\nsfpi_arch=$(uname -m)'
+
+    substituteInPlace tt_metal/hw/CMakeLists.txt \
+      --replace-fail 'file(TOUCH_NOCREATE "''${SFPI_BASE}/sfpi/compiler/bin/riscv-tt-elf-g++")' ""
   '';
 
   cmakeFlags = [
diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
index 178e2c5d59fc..9bee9deacb85 100644
--- a/pkgs/by-name/tt/tt-metal/sfpi.nix
+++ b/pkgs/by-name/tt/tt-metal/sfpi.nix
@@ -12,7 +12,7 @@
   expat,
 }:
 let
-  version = "7.96.0";
+  version = "8.4.0";
 in
 runCommand "sfpi-${version}"
   {
@@ -41,11 +41,11 @@ runCommand "sfpi-${version}"
       {
         aarch64-linux = fetchurl {
           url = "https://github.com/tenstorrent/sfpi/releases/download/${version}/sfpi_${version}_aarch64_debian.txz";
-          hash = "sha256-FFlRuD9Un1MQL7OzrfuJy56uaLqzjv8G0iy7+/oczK0=";
+          hash = "sha256-aPoe0sPvIevxHV4sgUZRPfUCj3N9W6nD45po9yCehbU=";
         };
         x86_64-linux = fetchurl {
           url = "https://github.com/tenstorrent/sfpi/releases/download/${version}/sfpi_${version}_x86_64_debian.txz";
-          hash = "sha256-5m9EUqPLUO0Ud+aQ5a8eLb3AaJTCRy4R3JHIA4qdHZ4=";
+          hash = "sha256-3rEcP6Swk0X9KE/FJHml9TeIUhH1fcTCj03FUS9lrkc=";
         };
       }
       ."${stdenv.hostPlatform.system}" or (throw "SFPI does not support ${stdenv.hostPlatform.system}");
