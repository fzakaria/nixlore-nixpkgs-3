From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] perfetto: fix cross-compilation conditional
Date: Thu, 24 Dec 2026 09:42:23 +0000
Message-ID: <606832.patch.be7588a52af8@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/be7588a52af8386f2f4667a00b21547e67aee0ec
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4feb2d8e513f621c3862f6ca1eb4dc5542b9e8ae)
---
 pkgs/by-name/pe/perfetto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index 4b9136c7da0a..2e303b154c6c 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -26,7 +26,7 @@
 
 let
   inherit (stdenv.hostPlatform) isStatic isDarwin extensions;
-  isCross = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  isCross = stdenv.buildPlatform != stdenv.hostPlatform;
   libName = "libperfetto${if isStatic then ".a" else extensions.sharedLibrary}";
 
   # Required for both the SDK and tools output:
