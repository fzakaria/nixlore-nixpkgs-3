From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl: fix flaky backup tests on slow builders
Date: Sun, 27 Dec 2026 14:20:39 +0000
Message-ID: <608069.patch.128eb317ba6b@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069/commits/128eb317ba6bf996a3e302c13d1619b551443d53
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/352530216
https://github.com/Ride-The-Lightning/RTL/pull/1892

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/rt/rtl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 53d79ee8970b..f8ff41a8c424 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -54,6 +54,13 @@ buildNpmPackage (finalAttrs: {
     substituteInPlace server/utils/config.ts \
       --replace-fail "join(dirname(fileURLToPath(import.meta.url)), '..', '..')" \
         "config.rtlConfFilePath"
+
+    # These tests expect the backup files to be written within 1 s or 100 ms. Slow or busy
+    # builders need longer, e.g. aarch64-linux: https://hydra.nixos.org/build/352530216
+    # Remove once a release includes https://github.com/Ride-The-Lightning/RTL/pull/1892.
+    substituteInPlace test/backend/lnd-getinfo-backup.test.mjs \
+      --replace-fail "setTimeout(resolve, 1000)" "setTimeout(resolve, 10000)" \
+      --replace-fail "setTimeout(resolve, 100))" "setTimeout(resolve, 10000))"
   '';
 
   preBuild = ''
