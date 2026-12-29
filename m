From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.emuscv: fix build on darwin
Date: Tue, 29 Dec 2026 17:15:19 +0000
Message-ID: <609024.patch.1786ebf1ee4e@nixpkgs.nixlore.dev>
In-Reply-To: <609024@nixpkgs.nixlore.dev>
References: <609024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609024/commits/1786ebf1ee4e2b5332481005ce2443f0b1851621
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/emuscv.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
index 2c0b75faed5d..c9230ad694f9 100644
--- a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   fetchFromGitLab,
   mkLibretroCore,
   stdenv,
@@ -15,8 +16,12 @@ mkLibretroCore {
     hash = "sha256-TuhEeKAKZym4bUlKfhWCdZIqdOrynd3eut1qcTaBgvk=";
   };
 
-  # Uses gcc by default, which doesn't link libstdc++
-  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
+  # Hardcodes gcc, which doesn't link libstdc++ on Linux and doesn't exist on darwin
+  makeFlags = [
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "HOSTCC=${buildPackages.stdenv.cc}/bin/cc"
+    "HOSTCXX=${buildPackages.stdenv.cc}/bin/c++"
+  ];
 
   meta = {
     description = "Epoch/Yeno Super Cassette Vision emulator core for libretro";
