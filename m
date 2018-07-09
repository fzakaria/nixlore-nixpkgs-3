From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] stage: add Linux checks
Date: Mon, 09 Jul 2018 16:01:51 +0000
Message-ID: <43259.patch.ad20a4a1c328@nixpkgs.nixlore.dev>
In-Reply-To: <43259@nixpkgs.nixlore.dev>
References: <43259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43259/commits/ad20a4a1c328967c7e4abe211f3dd63bb68bf966
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevent us evaluation on macOS systems where pkgsMusl &
pkgsi686Linux is unsupported.
---
 pkgs/top-level/stage.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 7b094c1c5ffd..cc70950c497c 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -137,7 +137,7 @@ let
     # All packages built with the Musl libc. This will override the
     # default GNU libc on Linux systems. Non-Linux systems are not
     # supported.
-    pkgsMusl = nixpkgsFun {
+    pkgsMusl = if stdenv.hostPlatform.isLinux then nixpkgsFun {
       localSystem = {
         parsed = stdenv.hostPlatform.parsed // {
           abi = {
@@ -147,11 +147,11 @@ let
           }.${stdenv.hostPlatform.parsed.abi.name} or lib.systems.parse.abis.musl;
         };
       };
-    };
+    } else throw "Musl libc only supports Linux systems.";
 
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
-    pkgsi686Linux = nixpkgsFun {
+    pkgsi686Linux = assert stdenv.hostPlatform.isLinux; nixpkgsFun {
       localSystem = {
         parsed = stdenv.hostPlatform.parsed // {
           cpu = lib.systems.parse.cpuTypes.i686;
