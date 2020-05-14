From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] p7zip: remove setup hook
Date: Thu, 14 May 2020 18:56:14 +0000
Message-ID: <87837.patch.3a0dada52634@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/3a0dada52634947b90c09df99b016d719d98fa3f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra won't build this so it probably shouldn't be used to extract
derivation sources. libarchive is a suitable alternative.
---
 pkgs/tools/archivers/p7zip/default.nix   | 2 --
 pkgs/tools/archivers/p7zip/setup-hook.sh | 5 -----
 2 files changed, 7 deletions(-)
 delete mode 100644 pkgs/tools/archivers/p7zip/setup-hook.sh

diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
index d6ad699eaa8d..189812d150e3 100644
--- a/pkgs/tools/archivers/p7zip/default.nix
+++ b/pkgs/tools/archivers/p7zip/default.nix
@@ -50,8 +50,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  setupHook = ./setup-hook.sh;
-
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
 
   meta = {
diff --git a/pkgs/tools/archivers/p7zip/setup-hook.sh b/pkgs/tools/archivers/p7zip/setup-hook.sh
deleted file mode 100644
index 4dc88f07c0bd..000000000000
--- a/pkgs/tools/archivers/p7zip/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-unpackCmdHooks+=(_try7zip)
-_try7zip() {
-    if ! [[ "$curSrc" =~ \.7z$ ]]; then return 1; fi
-    7z x "$curSrc"
-}
