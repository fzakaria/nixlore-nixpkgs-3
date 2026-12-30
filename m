From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debase: add riscv64-linux support
Date: Wed, 30 Dec 2026 14:15:16 +0000
Message-ID: <609450.patch.74cdda32b3e6@nixpkgs.nixlore.dev>
In-Reply-To: <609450@nixpkgs.nixlore.dev>
References: <609450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609450/commits/74cdda32b3e6c7798edfd7cf288662e4fd086612
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debase/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/debase/package.nix b/pkgs/by-name/de/debase/package.nix
index 424d38460dc5..3094c15911df 100644
--- a/pkgs/by-name/de/debase/package.nix
+++ b/pkgs/by-name/de/debase/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation rec {
         "x86_64"
       else if stdenv.hostPlatform.isAarch64 then
         "arm64"
+      else if stdenv.hostPlatform.isRiscV64 then
+        "riscv64"
       else
         throw "unsupported system: ${stdenv.system}"
     }"
@@ -78,6 +80,7 @@ stdenv.mkDerivation rec {
       # Only these systems are supported by Makefile
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
       "aarch64-darwin"
     ];
   };
