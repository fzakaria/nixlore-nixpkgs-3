From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] bintools-wrapper: Wrap ar, ranlib, and strip
Date: Sat, 28 Oct 2017 00:07:49 +0000
Message-ID: <30882.patch.04a34d7e9880@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/04a34d7e9880dd8fdfc133656e407f38ceb1a48b
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were oddly omitted previously.
---
 pkgs/build-support/bintools-wrapper/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 48fd8665cb47..c8c80d49056d 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -147,6 +147,21 @@ stdenv.mkDerivation {
         ln -s $ldPath/${targetPrefix}as $out/bin/${targetPrefix}as
       fi
 
+      # Create a symlink to ar (the archiver).
+      if [ -e $ldPath/${targetPrefix}ar ]; then
+        ln -s $ldPath/${targetPrefix}ar $out/bin/${targetPrefix}ar
+      fi
+
+      # Create a symlink to ranlib (the archive indexer).
+      if [ -e $ldPath/${targetPrefix}ranlib ]; then
+        ln -s $ldPath/${targetPrefix}ranlib $out/bin/${targetPrefix}ranlib
+      fi
+
+      # Create a symlink to strip
+      if [ -e $ldPath/${targetPrefix}strip ]; then
+        ln -s $ldPath/${targetPrefix}strip $out/bin/${targetPrefix}strip
+      fi
+
     '' + (if !useMacosReexportHack then ''
       wrap ${targetPrefix}ld ${./ld-wrapper.sh} ''${ld:-$ldPath/${targetPrefix}ld}
     '' else ''
