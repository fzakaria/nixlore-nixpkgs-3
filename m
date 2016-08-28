From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xautolock: fix compilation
Date: Sun, 28 Aug 2016 08:35:07 +0000
Message-ID: <18054.patch.853418526fe6@nixpkgs.nixlore.dev>
In-Reply-To: <18054@nixpkgs.nixlore.dev>
References: <18054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18054/commits/853418526fe6c61b25fcc64aecfdaedb1f8ed4a4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix compiler error, because storage size of status argument was unknown.
---
 pkgs/misc/screensavers/xautolock/default.nix       |  1 +
 pkgs/misc/screensavers/xautolock/processwait.patch | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/misc/screensavers/xautolock/processwait.patch

diff --git a/pkgs/misc/screensavers/xautolock/default.nix b/pkgs/misc/screensavers/xautolock/default.nix
index c050454790d0..79345c70cec0 100644
--- a/pkgs/misc/screensavers/xautolock/default.nix
+++ b/pkgs/misc/screensavers/xautolock/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
       url = "https://gist.githubusercontent.com/miekg/9430422/raw/f00965cd63c497d320f028a9972d1185b0dae039/14-add-lockaftersleep-patch";
       sha256 = "042lc5yyyl3zszll2l930apysd0lip26w0d0f0gjkl7sbhshgk8v";
     })
+    ./processwait.patch
   ];
   makeFlags="BINDIR=\${out}/bin MANPATH=\${out}/man";
   preBuild = "xmkmf";
diff --git a/pkgs/misc/screensavers/xautolock/processwait.patch b/pkgs/misc/screensavers/xautolock/processwait.patch
new file mode 100644
index 000000000000..ff0f3b7a26f7
--- /dev/null
+++ b/pkgs/misc/screensavers/xautolock/processwait.patch
@@ -0,0 +1,11 @@
+--- xautolock-2.2.orig/src/engine.c	2016-08-28 09:49:39.013009496 +0200
++++ xautolock-2.2/src/engine.c	2016-08-28 10:24:24.486255036 +0200
+@@ -210,7 +210,7 @@
+ #else /* VMS */
+   if (lockerPid)
+   {
+-#if !defined (UTEKV) && !defined (SYSV) && !defined (SVR4)
++#if !defined (UTEKV) && !defined (SYSV) && !defined (SVR4) && !defined(__GLIBC__)
+     union wait  status;      /* childs process status */
+ #else /* !UTEKV && !SYSV && !SVR4 */
+     int         status = 0;  /* childs process status */
