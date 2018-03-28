From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: Utilize meta.platforms
Date: Wed, 28 Mar 2018 00:30:40 +0000
Message-ID: <37953.patch.52f4be2c1fd6@nixpkgs.nixlore.dev>
In-Reply-To: <37953@nixpkgs.nixlore.dev>
References: <37953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37953/commits/52f4be2c1fd6d430437f917ec886cb12798efdb4
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unix-tools.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
index 2e2cc3cea880..0d6e8d1c6c2d 100644
--- a/pkgs/top-level/unix-tools.nix
+++ b/pkgs/top-level/unix-tools.nix
@@ -12,19 +12,20 @@
 
 let
 
-  singleBinary = cmd: providers:
-    if builtins.hasAttr hostPlatform.parsed.kernel.name providers then
-      runCommand cmd {} ''
-        mkdir -p $out/bin
+  singleBinary = cmd: providers: let
+      provider = "${providers.${hostPlatform.parsed.kernel.name} or "missing-package"}/bin/${cmd}";
+    in runCommand cmd {
+      meta.platforms = map (n: { kernel.name = n; }) (pkgs.lib.attrNames providers);
+    } ''
+      mkdir -p $out/bin
 
-        if ! [ -x "${providers.${hostPlatform.parsed.kernel.name}}/bin/${cmd}" ]; then
-          echo "Cannot find command ${cmd}"
-          exit 1
-        fi
+      if ! [ -x "${provider}" ]; then
+        echo "Cannot find command ${cmd}"
+        exit 1
+      fi
 
-        ln -s ${providers.${hostPlatform.parsed.kernel.name}}/bin/${cmd} $out/bin/${cmd}
-      ''
-    else throw "${hostPlatform.parsed.kernel.name} does not have ${cmd}";
+      ln -s "${provider}" "$out/bin/${cmd}"
+    '';
 
 in rec {
 
