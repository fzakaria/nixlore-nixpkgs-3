From: "Kyle Anderson" <24831484+kylekanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codegraph: pin to nodejs-slim_24
Date: Tue, 29 Dec 2026 13:28:15 +0000
Message-ID: <608927.patch.9e396e7ca3fb@nixpkgs.nixlore.dev>
In-Reply-To: <608927@nixpkgs.nixlore.dev>
References: <608927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608927/commits/9e396e7ca3fbc30bd9884f43b6f58030b506bfa5
X-GitHub-Login: kylekanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/co/codegraph/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codegraph/package.nix b/pkgs/by-name/co/codegraph/package.nix
index fe80f0c99929..24c0115f26e2 100644
--- a/pkgs/by-name/co/codegraph/package.nix
+++ b/pkgs/by-name/co/codegraph/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   autoPatchelfHook,
   makeWrapper,
-  nodejs-slim,
+  nodejs-slim_24,
   writeShellScript,
   curl,
   common-updater-scripts,
@@ -50,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/lib/codegraph
     cp -r lib $out/lib/codegraph/lib
-    ln -s ${lib.getExe nodejs-slim} $out/lib/codegraph/node
+    # codegraph refuses to start on Node.js 25 and later
+    ln -s ${lib.getExe nodejs-slim_24} $out/lib/codegraph/node
 
     install -Dm 755 bin/codegraph $out/lib/codegraph/bin/codegraph
 
