From: "Izuna Seikatsu" <izuna.seikatsu@ccbluex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] liquidlauncher-unwrapped: add aarch64-linux to platforms
Date: Thu, 01 Oct 2026 16:19:13 +0000
Message-ID: <569083.patch.970b48d38220@nixpkgs.nixlore.dev>
In-Reply-To: <569083@nixpkgs.nixlore.dev>
References: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083/commits/970b48d38220cfb8ab6b12ce1a55588eb9f13223
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261001161913.rcOr00mFCCh0drEYXXXtGX5IarhJDO5IvFulDR55dfk@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liquidlauncher-unwrapped/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
index fdc866780e5c..01f9e27d7cc9 100644
--- a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
@@ -111,6 +111,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ _1zun4 ];
     mainProgram = "liquidlauncher";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
