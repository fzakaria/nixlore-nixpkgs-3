From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.emuscv: init at 0-unstable-2026-10-14
Date: Sun, 27 Dec 2026 13:45:39 +0000
Message-ID: <537214.r6521625835@nixpkgs.nixlore.dev>
In-Reply-To: <537214@nixpkgs.nixlore.dev>
References: <537214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537214#pullrequestreview-6521625835
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227134539.6lSUoVCkMD3iKVrvQ5RgiiWU44w_njuMLiPnXodUvIo@z>

Changes requested.

Latest version fixes the aarch64-linux failure, no longer uses SDL2 and have other fixes.
See suggested diff below, please give it a try:

Suggested changes (diff)
```diff
diff --git a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
index be21f395d38c..2c0b75faed5d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
@@ -2,26 +2,26 @@
   lib,
   fetchFromGitLab,
   mkLibretroCore,
-  SDL2,
+  stdenv,
 }:
 mkLibretroCore {
   core = "emuscv";
-  version = "0-unstable-2026-06-20";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitLab {
     owner = "MaaaX-EPOCH84";
     repo = "libretro-emuscv";
-    rev = "9c94f7c7fc9906133092ba1cf2adb8f4354236fb";
-    hash = "sha256-dY5rePjFPWljyqvJox2yTEkV2nsT9IDcT4ViT0HF9dE=";
+    rev = "33900ce24f45c429b533fdae7844e04d64a9a1b9";
+    hash = "sha256-TuhEeKAKZym4bUlKfhWCdZIqdOrynd3eut1qcTaBgvk=";
   };
 
-  extraBuildInputs = [ SDL2 ];
-  buildFlags = [ "build-all" ];
+  # Uses gcc by default, which doesn't link libstdc++
+  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
 
   meta = {
     description = "Epoch/Yeno Super Cassette Vision emulator core for libretro";
     homepage = "https://gitlab.com/MaaaX-EPOCH84/libretro-emuscv";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ kaistarkk ];
   };
 }
```
