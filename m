From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trivial-buildrs: add isHook to makeSetupHook
Date: Wed, 18 Jul 2018 03:25:42 +0000
Message-ID: <43718.patch.805d868e0f89@nixpkgs.nixlore.dev>
In-Reply-To: <43718@nixpkgs.nixlore.dev>
References: <43718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43718/commits/805d868e0f891df67a6a52230cbb8553ae8b0416
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be used by find-bad-packages.nix.
---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f9816b2d0d7c..10ae7f3f2c7b 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -114,7 +114,7 @@ rec {
 
   # Make a package that just contains a setup hook with the given contents.
   makeSetupHook = { name ? "hook", deps ? [], substitutions ? {} }: script:
-    runCommand name substitutions
+    runCommand name (substitutions // { meta = { isHook = true; }; })
       (''
         mkdir -p $out/nix-support
         cp ${script} $out/nix-support/setup-hook
