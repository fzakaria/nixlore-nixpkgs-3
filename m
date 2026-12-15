From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnice: refresh musl.patch
Date: Tue, 15 Dec 2026 10:10:45 +0000
Message-ID: <602714.patch.6ba632ba2e76@nixpkgs.nixlore.dev>
In-Reply-To: <602714@nixpkgs.nixlore.dev>
References: <602714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602714/commits/6ba632ba2e76c5d43addff2c97b0340bc48a99d4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the issue that broke Darwin before.
---
 pkgs/by-name/li/libnice/musl.patch  | 187 +++++++++++++++++++---------
 pkgs/by-name/li/libnice/package.nix |   3 -
 2 files changed, 130 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/li/libnice/musl.patch b/pkgs/by-name/li/libnice/musl.patch
index bf5c2a890bbd..a6b9353fbedc 100644
--- a/pkgs/by-name/li/libnice/musl.patch
+++ b/pkgs/by-name/li/libnice/musl.patch
@@ -1,7 +1,7 @@
 From a7310137cf09e382e2642e39d4ade88942d564c3 Mon Sep 17 00:00:00 2001
 From: Alyssa Ross <hi@alyssa.is>
 Date: Fri, 19 Jun 2026 17:21:47 +0200
-Subject: [PATCH 1/3] tests: treat Glibc-style sendmmsg as default case
+Subject: [PATCH 1/4] tests: treat Glibc-style sendmmsg as default case
 
 As requested.
 
@@ -50,65 +50,73 @@ index 3f79de87..65576dea 100644
 GitLab
 
 
-From 145c542b442f4deb89e1cc8bb92e1ca02456f918 Mon Sep 17 00:00:00 2001
+From cff9240ab9bc49870191ffdd5be7dc280b9747ae Mon Sep 17 00:00:00 2001
 From: Alyssa Ross <hi@alyssa.is>
-Date: Mon, 15 Jun 2026 17:54:12 +0200
-Subject: [PATCH 2/3] tests: check sendmmsg prototype in Meson
+Date: Thu, 9 Jul 2026 11:23:13 +0200
+Subject: [PATCH 2/4] tests: check for presence of sendmmsg
 
-Checking the actual prototype we have rather than using hardcoded libc
-checks improves portability by being compatible with libcs that aren't
-explictly handled, but use the same prototype as a known libc.  For
-example, uClibc-ng uses the same prototype as FreeBSD, but wouldn't
-have been caught be the __FreeBSD__ check.
+This is a prerequisite for properly checking presence of prototypes
+rather than hardcoding platforms: we'll need to differentiate between
+sendmmsg absent (which is fine) and sendmmsg having a prototype we
+don't handle (which is not).
 ---
- tests/instrument-send.c |  4 ++--
- tests/meson.build       | 18 +++++++++++++++++-
- 2 files changed, 19 insertions(+), 3 deletions(-)
+ tests/instrument-send.c | 14 ++++++++------
+ tests/meson.build       |  8 +++++++-
+ 2 files changed, 15 insertions(+), 7 deletions(-)
 
 diff --git a/tests/instrument-send.c b/tests/instrument-send.c
-index 65576dea..9903619a 100644
+index 65576dea..2514effb 100644
 --- a/tests/instrument-send.c
 +++ b/tests/instrument-send.c
-@@ -190,7 +190,7 @@ sendmsg (int sockfd, const struct msghdr *msg, int flags)
+@@ -190,28 +190,30 @@ sendmsg (int sockfd, const struct msghdr *msg, int flags)
    }
  }
  
 -#ifdef __FreeBSD__
-+#if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
++#if defined(HAVE_SENDMMSG)
++# ifdef __FreeBSD__
  ssize_t
  sendmmsg (int sockfd, struct mmsghdr *msgvec, size_t vlen, int flags)
- #else
-@@ -202,7 +202,7 @@ sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)
+-#else
++# else
+ int
+ sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)
+-#endif
++# endif
+ {
+   if (should_inject_ewouldblock ()) {
      errno = EWOULDBLOCK;
      return -1;
    } else {
 -#ifdef __FreeBSD__
-+#if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
++# ifdef __FreeBSD__
      ssize_t ret = ((int (*) (int sockfd, struct mmsghdr *msgvec, size_t vlen, int flags)) (
          dlsym (RTLD_NEXT, "sendmmsg"))) (sockfd, msgvec, vlen, flags);
- #else
+-#else
++# else
+     int ret = ((int (*) (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)) (
+         dlsym (RTLD_NEXT, "sendmmsg"))) (sockfd, msgvec, vlen, flags);
+-#endif
++# endif
+     if (ret != -1) {
+       increment_messages_sent (ret);
+     }
+     return ret;
+   }
+ }
++#endif
 diff --git a/tests/meson.build b/tests/meson.build
-index 7a4ce651..29888c29 100644
+index 7a4ce651..e9949680 100644
 --- a/tests/meson.build
 +++ b/tests/meson.build
-@@ -102,9 +102,25 @@ if gst_dep.found() and not static_build
+@@ -102,9 +102,15 @@ if gst_dep.found() and not static_build
      ]
      gst_env = environment()
      dl_dep = cc.find_library('dl')
 +
 +    instrument_send_lib_c_args = ['-DG_LOG_DOMAIN="libnice-instrument-send"']
-+    if cc.compiles('''
-+      #include <sys/socket.h>
-+      static int (*f) (int, struct mmsghdr *, unsigned int, int) = &sendmmsg;
-+    ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'Glibc-style sendmmsg')
-+      # We consider this the default.
-+    elif cc.compiles('''
-+      #include <sys/socket.h>
-+      static ssize_t (*f) (int, struct mmsghdr *, size_t, int) = &sendmmsg;
-+    ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'FreeBSD-style sendmmsg')
-+      instrument_send_lib_c_args += ['-DHAVE_FREEBSD_STYLE_SENDMMSG']
-+    else
-+      error('sendmmsg not present or has unknown prototype')
++    if cc.has_function('sendmmsg')
++      instrument_send_lib_c_args += ['-DHAVE_SENDMMSG']
 +    endif
 +
      instrument_send_lib = shared_library('instrument-send',
@@ -122,10 +130,75 @@ index 7a4ce651..29888c29 100644
 GitLab
 
 
-From 4565af6fe9fe01164b072710ad18e537608d3a40 Mon Sep 17 00:00:00 2001
+From 5ae7624c5877021ec568c943dc098455f3d6bc69 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Mon, 15 Jun 2026 17:54:12 +0200
+Subject: [PATCH 3/4] tests: check sendmmsg prototype in Meson
+
+Checking the actual prototype we have rather than using hardcoded libc
+checks improves portability by being compatible with libcs that aren't
+explictly handled, but use the same prototype as a known libc.  For
+example, uClibc-ng uses the same prototype as FreeBSD, but wouldn't
+have been caught be the __FreeBSD__ check.
+---
+ tests/instrument-send.c |  4 ++--
+ tests/meson.build       | 13 +++++++++++++
+ 2 files changed, 15 insertions(+), 2 deletions(-)
+
+diff --git a/tests/instrument-send.c b/tests/instrument-send.c
+index 2514effb..ebf9c65c 100644
+--- a/tests/instrument-send.c
++++ b/tests/instrument-send.c
+@@ -191,7 +191,7 @@ sendmsg (int sockfd, const struct msghdr *msg, int flags)
+ }
+ 
+ #if defined(HAVE_SENDMMSG)
+-# ifdef __FreeBSD__
++# if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
+ ssize_t
+ sendmmsg (int sockfd, struct mmsghdr *msgvec, size_t vlen, int flags)
+ # else
+@@ -203,7 +203,7 @@ sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)
+     errno = EWOULDBLOCK;
+     return -1;
+   } else {
+-# ifdef __FreeBSD__
++# if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
+     ssize_t ret = ((int (*) (int sockfd, struct mmsghdr *msgvec, size_t vlen, int flags)) (
+         dlsym (RTLD_NEXT, "sendmmsg"))) (sockfd, msgvec, vlen, flags);
+ # else
+diff --git a/tests/meson.build b/tests/meson.build
+index e9949680..b571946a 100644
+--- a/tests/meson.build
++++ b/tests/meson.build
+@@ -106,6 +106,19 @@ if gst_dep.found() and not static_build
+     instrument_send_lib_c_args = ['-DG_LOG_DOMAIN="libnice-instrument-send"']
+     if cc.has_function('sendmmsg')
+       instrument_send_lib_c_args += ['-DHAVE_SENDMMSG']
++      if cc.compiles('''
++        #include <sys/socket.h>
++        static int (*f) (int, struct mmsghdr *, unsigned int, int) = &sendmmsg;
++      ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'Glibc-style sendmmsg')
++        # We consider this the default.
++      elif cc.compiles('''
++        #include <sys/socket.h>
++        static ssize_t (*f) (int, struct mmsghdr *, size_t, int) = &sendmmsg;
++      ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'FreeBSD-style sendmmsg')
++        instrument_send_lib_c_args += ['-DHAVE_FREEBSD_STYLE_SENDMMSG']
++      else
++        error('sendmmsg has unknown prototype')
++      endif
+     endif
+ 
+     instrument_send_lib = shared_library('instrument-send',
+-- 
+GitLab
+
+
+From 4035d114b513853201109b4fd470c76956693607 Mon Sep 17 00:00:00 2001
 From: Alyssa Ross <hi@alyssa.is>
 Date: Wed, 17 Jun 2026 11:53:11 +0200
-Subject: [PATCH 3/3] tests: support NetBSD/musl-style sendmmsg
+Subject: [PATCH 4/4] tests: support NetBSD/musl-style sendmmsg
 
 Fixes compilation for these platforms.
 ---
@@ -134,45 +207,45 @@ Fixes compilation for these platforms.
  2 files changed, 11 insertions(+)
 
 diff --git a/tests/instrument-send.c b/tests/instrument-send.c
-index 9903619a..20c02b30 100644
+index ebf9c65c..871fcaab 100644
 --- a/tests/instrument-send.c
 +++ b/tests/instrument-send.c
-@@ -193,6 +193,9 @@ sendmsg (int sockfd, const struct msghdr *msg, int flags)
- #if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
+@@ -194,6 +194,9 @@ sendmsg (int sockfd, const struct msghdr *msg, int flags)
+ # if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
  ssize_t
  sendmmsg (int sockfd, struct mmsghdr *msgvec, size_t vlen, int flags)
-+#elif defined(HAVE_NETBSD_STYLE_SENDMMSG)
++# elif defined(HAVE_NETBSD_STYLE_SENDMMSG)
 +int
 +sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, unsigned int flags)
- #else
+ # else
  int
  sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)
-@@ -205,6 +208,9 @@ sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)
- #if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
+@@ -206,6 +209,9 @@ sendmmsg (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)
+ # if defined(HAVE_FREEBSD_STYLE_SENDMMSG)
      ssize_t ret = ((int (*) (int sockfd, struct mmsghdr *msgvec, size_t vlen, int flags)) (
          dlsym (RTLD_NEXT, "sendmmsg"))) (sockfd, msgvec, vlen, flags);
-+#elif defined(HAVE_NETBSD_STYLE_SENDMMSG)
++# elif defined(HAVE_NETBSD_STYLE_SENDMMSG)
 +    int ret = ((int (*) (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, unsigned int flags)) (
 +        dlsym (RTLD_NEXT, "sendmmsg"))) (sockfd, msgvec, vlen, flags);
- #else
+ # else
      int ret = ((int (*) (int sockfd, struct mmsghdr *msgvec, unsigned int vlen, int flags)) (
          dlsym (RTLD_NEXT, "sendmmsg"))) (sockfd, msgvec, vlen, flags);
 diff --git a/tests/meson.build b/tests/meson.build
-index 29888c29..3827dc2b 100644
+index b571946a..5b35c501 100644
 --- a/tests/meson.build
 +++ b/tests/meson.build
-@@ -114,6 +114,11 @@ if gst_dep.found() and not static_build
-       static ssize_t (*f) (int, struct mmsghdr *, size_t, int) = &sendmmsg;
-     ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'FreeBSD-style sendmmsg')
-       instrument_send_lib_c_args += ['-DHAVE_FREEBSD_STYLE_SENDMMSG']
-+    elif cc.compiles('''
-+      #include <sys/socket.h>
-+      static int (*f) (int, struct mmsghdr *, unsigned int, unsigned int) = &sendmmsg;
-+    ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'NetBSD-style sendmmsg')
-+      instrument_send_lib_c_args += ['-DHAVE_NETBSD_STYLE_SENDMMSG']
-     else
-       error('sendmmsg not present or has unknown prototype')
-     endif
+@@ -116,6 +116,11 @@ if gst_dep.found() and not static_build
+         static ssize_t (*f) (int, struct mmsghdr *, size_t, int) = &sendmmsg;
+       ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'FreeBSD-style sendmmsg')
+         instrument_send_lib_c_args += ['-DHAVE_FREEBSD_STYLE_SENDMMSG']
++      elif cc.compiles('''
++        #include <sys/socket.h>
++        static int (*f) (int, struct mmsghdr *, unsigned int, unsigned int) = &sendmmsg;
++      ''', args: ['-D_GNU_SOURCE', '-Werror=incompatible-pointer-types'], name: 'NetBSD-style sendmmsg')
++        instrument_send_lib_c_args += ['-DHAVE_NETBSD_STYLE_SENDMMSG']
+       else
+         error('sendmmsg has unknown prototype')
+       endif
 -- 
 GitLab
 
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 8a162fcbeb4f..0ef0d5ef66da 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -47,9 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Bumps the gupnp_igd_dep version requested to 1.6
     # https://gitlab.freedesktop.org/libnice/libnice/-/merge_requests/255
     ./gupnp-igd-bump.patch
-  ]
-  # TODO: investigate what's wrong
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     # https://gitlab.freedesktop.org/libnice/libnice/-/merge_requests/353
     ./musl.patch
   ];
