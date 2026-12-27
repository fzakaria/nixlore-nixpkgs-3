From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libretro.bsnes-hd: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:41 +0000
Message-ID: <608274.patch.777aa50e3116@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/777aa50e3116c3efb9144d031c8c3b5c13768fcc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/bsnes-hd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes-hd.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes-hd.nix
index 634fdd4ffd95..4331e3296428 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes-hd.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes-hd.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   mkLibretroCore,
   libxext,
@@ -26,7 +27,7 @@ mkLibretroCore {
     "-C"
     "bsnes"
     "target=libretro"
-    "platform=linux"
+    "platform=${if stdenv.hostPlatform.isDarwin then "macos" else "linux"}"
   ];
 
   postBuild = "cd bsnes/out";
