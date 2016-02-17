From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] ghcjs: log path to nodejs in libdir
Date: Wed, 17 Feb 2016 16:20:05 +0000
Message-ID: <13074.patch.d443adb14938@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074/commits/d443adb1493829dcb7d7b43313068828a46c906d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index e87371c804b7..65a21c6cfd1c 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -131,6 +131,9 @@ in buildEnv {
     $out/bin/ghcjs-pkg recache
     $out/bin/ghcjs-pkg check
 
+    # symlink node
+    echo ${nodejs}/bin/node > 2${ghcjsLibDir}/node
+
     touch ${ghcjsLibDir}/ghcjs_boot.completed
   '';
   passthru = {
