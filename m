From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: link readline statically on darwin
Date: Fri, 01 Jan 2027 19:35:58 +0000
Message-ID: <610257.patch.27860a67f298@nixpkgs.nixlore.dev>
In-Reply-To: <610257@nixpkgs.nixlore.dev>
References: <610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610257/commits/27860a67f2983ffcc59cd0d32fe6d0632ce0bd41
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ELF systems, bash's getenv normally takes precedence over libc's.
On Darwin, it binds readline's getenv to libSystem, so ~ can still
expand to the old HOME after an assignment.

Static linking lets readline use bash's own variable lookup.

In addition to addressing a buggy behavior, it also fixes a bunch of
test failures in passthru.tests.withChecks.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/shells/bash/5.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index ced1506ed373..8ca01ce4e048 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  stdenvAdapters,
   buildPackages,
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
@@ -150,7 +151,14 @@ lib.warnIf (withDocs != null)
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ stdenv.cc.bintools ];
 
-    buildInputs = lib.optionals interactive [ readline ];
+    # Make sure getenv called by readline is bash's, not libSystem's.
+    # TODO: Link to bug-bash report once it's published.
+    buildInputs = lib.optional interactive (
+      if stdenv.hostPlatform.isDarwin then
+        readline.override { stdenv = stdenvAdapters.makeStaticLibraries stdenv; }
+      else
+        readline
+    );
 
     enableParallelBuilding = true;
 
