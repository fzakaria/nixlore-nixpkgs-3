From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ghidra-extensions.kaiju: fix native library directory on aarch64-linux
Date: Sun, 27 Dec 2026 15:53:09 +0000
Message-ID: <608110.patch.e916753fb6e8@nixpkgs.nixlore.dev>
In-Reply-To: <608110@nixpkgs.nixlore.dev>
References: <608110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608110/commits/e916753fb6e88af7eea19dbee6ecf42a8f6560d7
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
index e1277aa8abc3..75bb25f6e5e2 100644
--- a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
@@ -10,7 +10,7 @@ let
   ghidraPlatformName =
     {
       x86_64-linux = "linux_x86_64";
-      aarch64-linux = "linux_x86_64";
+      aarch64-linux = "linux_arm_64";
       aarch64-darwin = "mac_arm_64";
     }
     .${stdenv.hostPlatform.system}
