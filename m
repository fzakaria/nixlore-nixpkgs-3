From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] bun: only depend on nasm for x86_64
Date: Sat, 22 Aug 2026 12:53:52 +0000
Message-ID: <555390.patch.fc71b1c789f6@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/fc71b1c789f64e71e6b9855da127649128194ee7
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125352.IKJV7aY9ELcfM2pyGRjIXcyB6EtslQYMVICueP2wiX8@z>

---
 pkgs/by-name/bu/bun-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index f7b74cc6d91b..39c705683346 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -258,13 +258,13 @@ stdenv.mkDerivation (finalAttrs: {
     go
     perl
     gitMinimal
-    nasm
     llvmPackages.clang
     llvmPackages.llvm
     llvmPackages.lld
     rustcWithLibSrc
     cargo
   ]
+  ++ lib.optional hostPlatform.isx86_64 nasm
   ++ lib.optionals isDarwin [
     cctools
     darwin.bootstrap_cmds
