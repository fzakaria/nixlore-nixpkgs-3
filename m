From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.emuscv: init at 0-unstable-2026-10-14
Date: Tue, 29 Dec 2026 15:55:39 +0000
Message-ID: <537214.c8191291227@nixpkgs.nixlore.dev>
In-Reply-To: <537214@nixpkgs.nixlore.dev>
References: <537214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537214#issuecomment-8191291227
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229155539.WPblfB4nBJVi88Zg5VBieSKtvOcdn5Lgmgv6SG7nZyA@z>

darwin compiles two helper programs with a hardcoded `gcc` and `g++` and fails build with `gcc: command not found`, the following diff fixed it for me and now builds and loads on all three platforms:

```diff
--- a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   fetchFromGitLab,
   mkLibretroCore,
   stdenv,
@@ -15,8 +16,12 @@
     hash = "sha256-TuhEeKAKZym4bUlKfhWCdZIqdOrynd3eut1qcTaBgvk=";
   };
 
-  # Uses gcc by default, which doesn't link libstdc++
-  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
+    # Hardcodes gcc, which doesn't link libstdc++ on Linux and doesn't exist on darwin
+  makeFlags = [
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "HOSTCC=${buildPackages.stdenv.cc}/bin/cc"
+    "HOSTCXX=${buildPackages.stdenv.cc}/bin/c++"
+  ];
 
   meta = {
     description = "Epoch/Yeno Super Cassette Vision emulator core for libretro";
```
