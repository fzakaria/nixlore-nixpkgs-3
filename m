From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: fix printf detection on NetBSD and restore NLS
Date: Sat, 26 Dec 2026 01:08:26 +0000
Message-ID: <607464.patch.b1e0c162ac26@nixpkgs.nixlore.dev>
In-Reply-To: <607464@nixpkgs.nixlore.dev>
References: <607464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607464/commits/b1e0c162ac26750ecb42a705465cd4e8c3bb6c60
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundled gettext incorrectly assumes NetBSD lacks positional printf
arguments when cross-compiling, causing an unnecessary fallback to
fail on _GL_INLINE.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/shells/bash/5.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index ced1506ed373..2b7a19a49192 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -123,18 +123,10 @@ lib.warnIf (withDocs != null)
     ++ lib.optionals stdenv.hostPlatform.isCygwin [
       "bash_cv_dev_stdin=present"
       "bash_cv_dev_fd=standard"
-      "gt_cv_func_printf_posix=yes"
     ]
-    ++
-      lib.optionals
-        (
-          stdenv.hostPlatform.libc == "musl"
-          # xsize.h:38:23: error: unknown type name '_GL_INLINE'
-          || stdenv.hostPlatform.isNetBSD
-        )
-        [
-          "--disable-nls"
-        ]
+    # Bundled gettext assumes these targets lack positional printf arguments.
+    ++ lib.optional (with stdenv.hostPlatform; isCygwin || isNetBSD) "gt_cv_func_printf_posix=yes"
+    ++ lib.optional (stdenv.hostPlatform.libc == "musl") "--disable-nls"
     ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
       # /dev/fd is optional on FreeBSD. we need it to work when built on a system
       # with it and transferred to a system without it! This includes linux cross.
