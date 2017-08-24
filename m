From: =?utf-8?q?Ga=C3=ABl_Donval?= <gdonval+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add patch to enable SIGBUS capture
Date: Thu, 24 Aug 2017 15:01:00 +0000
Message-ID: <28536.patch.3eca1c5500aa@nixpkgs.nixlore.dev>
In-Reply-To: <28536@nixpkgs.nixlore.dev>
References: <28536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536/commits/3eca1c5500aa2477b078b9764949b1ef4bf0c117
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernels older than 3.18.6 emit SIGBUS signal upon stackoverflow instead of SIGSEGV. This patch enables the capture of SIGBUS (just as it is done on Darwin).

Applying it fixes https://github.com/NixOS/nixpkgs/issues/6028 and https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324255704
---
 pkgs/development/libraries/libsigsegv/sigbus_fix.patch | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/development/libraries/libsigsegv/sigbus_fix.patch

diff --git a/pkgs/development/libraries/libsigsegv/sigbus_fix.patch b/pkgs/development/libraries/libsigsegv/sigbus_fix.patch
new file mode 100644
index 000000000000..6f1c399041dd
--- /dev/null
+++ b/pkgs/development/libraries/libsigsegv/sigbus_fix.patch
@@ -0,0 +1,8 @@
+--- a/src/signals.h	2017-08-23 14:07:05.000000000 +0100
++++ b/src/signals.h	2017-08-23 14:06:53.000000000 +0100
+@@ -18,4 +18,4 @@
+ /* List of signals that are sent when an invalid virtual memory address
+    is accessed, or when the stack overflows.  */
+ #define SIGSEGV_FOR_ALL_SIGNALS(var,body) \
+-  { int var; var = SIGSEGV; { body } }
++  { int var; var = SIGSEGV; { body } var = SIGBUS; { body } }
