From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: fix build on x86_64-netbsd
Date: Mon, 14 Dec 2026 15:10:36 +0000
Message-ID: <602357.patch.8c5120ff6425@nixpkgs.nixlore.dev>
In-Reply-To: <602357@nixpkgs.nixlore.dev>
References: <602357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602357/commits/8c5120ff6425a2cbe2930f1afc105f486b646ffa
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails the build of the intl/ subdirectory with:

  xsize.h:38:23: error: unknown type name '_GL_INLINE'

It's unclear to me why this happens, the configure script should set
this via m4/extern-inline.m4.
---
 pkgs/shells/bash/5.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..ced1506ed373 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -125,9 +125,16 @@ lib.warnIf (withDocs != null)
       "bash_cv_dev_fd=standard"
       "gt_cv_func_printf_posix=yes"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
-      "--disable-nls"
-    ]
+    ++
+      lib.optionals
+        (
+          stdenv.hostPlatform.libc == "musl"
+          # xsize.h:38:23: error: unknown type name '_GL_INLINE'
+          || stdenv.hostPlatform.isNetBSD
+        )
+        [
+          "--disable-nls"
+        ]
     ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
       # /dev/fd is optional on FreeBSD. we need it to work when built on a system
       # with it and transferred to a system without it! This includes linux cross.
