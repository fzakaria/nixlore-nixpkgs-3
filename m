From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] lean4: add ability to choose stage to go up to
Date: Thu, 12 Nov 2026 23:14:40 +0000
Message-ID: <587419.patch.887c2cb141ef@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/887c2cb141ef82d7d25d43f7744b6005951fbc9a
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231440.nr2a54O47Hkclfp11TjUoHEC7qdWQ8ejg7in8vSDPb0@z>

stage1 is usually enough, but if stage0 is not up to date there can be
issues with that build and going up to stage2 is necessary.

this may come in handy to build -rc's or nightly Lean toolchains
---
 pkgs/by-name/le/lean4/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index e9a8ef1df022..8596eb305485 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -15,10 +15,22 @@
   enableMimalloc ? true,
   perl,
   versionCheckHook,
+
+  # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
+  # obscure issues can arise if the checked-in `stage0` is not up-to-date.
+  leanStage ? 1,
 }:
+
 let
   cadical' = cadical.override { version = "2.1.3"; };
 in
+
+assert lib.elem leanStage [
+  1
+  2
+  3
+];
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
   version = "4.35.0";
@@ -116,6 +128,16 @@ stdenv.mkDerivation (finalAttrs: {
     fi
   '';
 
+  buildFlags = [
+    "all"
+    "stage${toString leanStage}"
+  ];
+
+  installFlags = [
+    "-C"
+    "stage${toString leanStage}"
+  ];
+
   postFixup = ''
     # Replace the installed copy of `leantar` with a symlink.
     ln -sf ${leangz}/bin/leantar $out/bin/leantar
