From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] bintools-wrapper: disable bindnow and relro on Darwin
Date: Thu, 31 Dec 2026 13:01:29 +0000
Message-ID: <609808.patch.75c14ec0c080@nixpkgs.nixlore.dev>
In-Reply-To: <609808@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808/commits/75c14ec0c08018866f8991abbfc172a79c10d139
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These hardening flags add `-z now` and `-z relro`, which are ELF linker options. ld64, lld, and mold all reject `-z` when linking Mach-O.

The wrapper assumes these flags are supported unless the wrapped package's `bin/ld` rejects them. mold has no `bin/ld`, only `bin/ld64.mold`, so they stayed enabled.

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/build-support/bintools-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 2b74e20ec173..615472a81f9d 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -380,7 +380,7 @@ stdenvNoCC.mkDerivation {
       hardening_unsupported_flags+=" pic"
     ''
 
-    + optionalString (targetPlatform.isAvr || targetPlatform.isPE) ''
+    + optionalString (targetPlatform.isAvr || targetPlatform.isPE || targetPlatform.isDarwin) ''
       hardening_unsupported_flags+=" relro bindnow"
     ''
 
