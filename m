From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: Fix GCVE-25-2026-12-93-1
Date: Wed, 30 Dec 2026 20:44:05 +0000
Message-ID: <609568.patch.9a85d6f94f6a@nixpkgs.nixlore.dev>
In-Reply-To: <609568@nixpkgs.nixlore.dev>
References: <609568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609568/commits/9a85d6f94f6afdba4000396486bb24e876445a1b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a manual backport of the change from #608775. I didn't want to
bump from 4.100.1 to 4.100.4 and the patch did not apply so it was
altered to apply to the 4.100.1 release.

Not-Cherry-Picked-Because: stable has another version
---
 .../ex/exim/GCVE-25-2026-12-93-1.patch        | 42 +++++++++++++++++++
 pkgs/by-name/ex/exim/package.nix              |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ex/exim/GCVE-25-2026-12-93-1.patch

diff --git a/pkgs/by-name/ex/exim/GCVE-25-2026-12-93-1.patch b/pkgs/by-name/ex/exim/GCVE-25-2026-12-93-1.patch
new file mode 100644
index 000000000000..196a3d4dbe68
--- /dev/null
+++ b/pkgs/by-name/ex/exim/GCVE-25-2026-12-93-1.patch
@@ -0,0 +1,42 @@
+From 58e4bd0779ec2809d6d55e54742cbb2353c871c2 Mon Sep 17 00:00:00 2001
+From: Jeremy Harris <jgh146exb@wizmail.org>
+Date: Fri, 18 Dec 2026 14:28:09 +0000
+Subject: [PATCH] CHUNKING: handle RSET before BDAT LAST
+
+
+Backported to the 4.100.1 release tarball for nixpkgs: paths adjusted to
+the tarball layout, ChangeLog and testsuite hunks dropped.
+---
+ src/receive.c | 5 ++++-
+ src/tls-gnu.c | 2 +-
+ 2 files changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/src/receive.c b/src/receive.c
+index 2217c1c25..944322d6b 100644
+--- a/src/receive.c
++++ b/src/receive.c
+@@ -2339,7 +2339,10 @@ OVERSIZE:
+       }
+     else if (nextch >= 0)	/* not EOF, ERR etc */
+       receive_ungetc(nextch);		/* For next time */
+-    else ch = nextch;                   /* Cause main loop to exit at end */
++    else if (nextch == ERR)
++      { message_ended = END_PROTOCOL; break; }
++    else
++      ch = nextch;		/* EOF: do line-end handling */
+     }
+ 
+   /* We have got to the real line end. Terminate the string and release store
+diff --git a/src/tls-gnu.c b/src/tls-gnu.c
+index b818fa556..e58252e48 100644
+--- a/src/tls-gnu.c
++++ b/src/tls-gnu.c
+@@ -4016,7 +4016,7 @@ Returns:    the next character or EOF
+ */
+ 
+ int
+-tls_getc(const const in_processing * inp, unsigned lim)
++tls_getc(const in_processing * inp, unsigned lim)
+ {
+ exim_gnutls_state_st * state = &state_server;
+ 
diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index e71750190b0c..02718744bbd6 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6ftB9nJKWxNtZMnRnbxfJklK+Hmj5+MZD5Fjnqp5+g0=";
   };
 
+  patches = [
+    ./GCVE-25-2026-12-93-1.patch
+  ];
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ pkg-config ];
