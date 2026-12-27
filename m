From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl: fix flaky backup test on slow builders
Date: Sun, 27 Dec 2026 14:20:39 +0000
Message-ID: <608069.patch.0bce40137c17@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069/commits/0bce40137c175ff103ef2ea57643ba903e7d86f8
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/352530216

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/rt/rtl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 53d79ee8970b..590bee3c3cdc 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -54,6 +54,12 @@ buildNpmPackage (finalAttrs: {
     substituteInPlace server/utils/config.ts \
       --replace-fail "join(dirname(fileURLToPath(import.meta.url)), '..', '..')" \
         "config.rtlConfFilePath"
+
+    # This test expects six parallel 4 MiB writes to finish within one second. Slow or busy
+    # builders need longer, e.g. aarch64-linux: https://hydra.nixos.org/build/352530216
+    # Remove once the upstream test waits for the writes instead of sleeping.
+    substituteInPlace test/backend/lnd-getinfo-backup.test.mjs \
+      --replace-fail "setTimeout(resolve, 1000)" "setTimeout(resolve, 10000)"
   '';
 
   preBuild = ''
