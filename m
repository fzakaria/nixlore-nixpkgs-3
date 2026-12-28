From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix build without python support
Date: Mon, 28 Dec 2026 11:49:57 +0000
Message-ID: <608434.patch.ff0a1f34d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <608434@nixpkgs.nixlore.dev>
References: <608434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608434/commits/ff0a1f34d6b792bcb7c1639bb946d635351d4cc7
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The post build phase would run a python command regardless of whether
python is at all enabled (and thus available), causing the build to
fail.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/gd/gdb/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 592afe0fe227..009b3b4e4e4d 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -196,7 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Remove Info files already provided by Binutils and other packages.
     rm -v $out/share/info/bfd.info
-
+  ''
+  + lib.optionalString pythonSupport ''
     # Make sure pyc files are generated before fixup
     python3 -m compileall $out/share/gdb/python/gdb
   '';
