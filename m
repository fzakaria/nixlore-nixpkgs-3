From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba4: fix build on darwin
Date: Wed, 30 Dec 2026 18:16:03 +0000
Message-ID: <609521.patch.7e184f33e1e4@nixpkgs.nixlore.dev>
In-Reply-To: <609521@nixpkgs.nixlore.dev>
References: <609521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609521/commits/7e184f33e1e49120404900e58223f5ee434f81e3
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch code that fails in newer stricter clang versions (issues appeared between versions 21.1.8 to 23.1.7).
---
 pkgs/servers/samba/4.x.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 32a9f33c7279..aa123950452c 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -204,13 +204,23 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs ./buildtools/bin
   ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin (
     # The discard_const macro casts through uintptr_t, which newer clang
     # rejects as non-constant in static initializers. Use a direct cast.
-    substituteInPlace lib/replace/replace.h --replace-fail \
-      '#define discard_const(ptr) ((void *)((uintptr_t)(ptr)))' \
-      '#define discard_const(ptr) ((void *)(ptr))'
-  ''
+    ''
+      substituteInPlace lib/replace/replace.h --replace-fail \
+        '#define discard_const(ptr) ((void *)((uintptr_t)(ptr)))' \
+        '#define discard_const(ptr) ((void *)(ptr))'
+    ''
+    +
+      # Newer stricter clang versions (issue appeared between version 21.1.8 to
+      # 23.1.7) treat this as error
+      ''
+        substituteInPlace source3/lib/sysquotas_4B.c --replace-fail \
+          'ret = quotactl(path, cmd, id, qblk);' \
+          'ret = quotactl(path, cmd, id, (caddr_t)qblk);'
+      ''
+  )
   + lib.optionalString isCross ''
     substituteInPlace wscript source3/wscript nsswitch/wscript_build lib/replace/wscript source4/ntvfs/sysdep/wscript_configure --replace-fail 'sys.platform' '"${stdenv.hostPlatform.parsed.kernel.name}"'
   '';
