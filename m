From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speex: fix CVE-2026-116741
Date: Wed, 16 Dec 2026 22:31:39 +0000
Message-ID: <603434.patch.63601fb6129e@nixpkgs.nixlore.dev>
In-Reply-To: <603434@nixpkgs.nixlore.dev>
References: <603434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603434/commits/63601fb6129ec113762b73b8bc6ee4ba0e14a835
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (DeepSeek-V4.1-Flash)
---
 pkgs/development/libraries/speex/default.nix  |  5 ++++
 .../speex/patches/CVE-2026-116741.patch       | 30 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/speex/patches/CVE-2026-116741.patch

diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
index 91ba065e6d7a..002eb2a8fe43 100644
--- a/pkgs/development/libraries/speex/default.nix
+++ b/pkgs/development/libraries/speex/default.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-S0TU8rOKNwotmKeDKf78VqDPk9HBvnACkhe6rmYo/uo=";
   };
 
+  # CVE-2026-116741, from Debian's speex 1.2.1-4 package.
+  patches = [
+    ./patches/CVE-2026-116741.patch
+  ];
+
   postPatch = ''
     sed -i '/AC_CONFIG_MACRO_DIR/i PKG_PROG_PKG_CONFIG' configure.ac
   '';
diff --git a/pkgs/development/libraries/speex/patches/CVE-2026-116741.patch b/pkgs/development/libraries/speex/patches/CVE-2026-116741.patch
new file mode 100644
index 000000000000..81b3b5fd1760
--- /dev/null
+++ b/pkgs/development/libraries/speex/patches/CVE-2026-116741.patch
@@ -0,0 +1,30 @@
+From 09b569d1b437e5edccf3406a38714ad795e46d38 Mon Sep 17 00:00:00 2001
+From: Tristan Matthews <tmatth@videolan.org>
+Date: Thu, 22 Oct 2026 09:00:44 -0400
+Subject: [PATCH] bits: fix OOB write in read_whole_bytes for non-owned buffers
+
+Fixes https://github.com/xiph/speex/issues/42
+
+Reported by HaiND (Nguyen Dinh Hai), Post and Telecommunication Institute of Technology, github.com/Haind03.
+Applied-Upstream: https://gitlab.xiph.org/xiph/speex/-/commit/09b569d1b437e5edccf3406a38714ad795e46d38
+Bug-Debian: https://bugs.debian.org/1152912
+---
+ libspeex/bits.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libspeex/bits.c b/libspeex/bits.c
+index 4f457af..c5546e8 100644
+--- a/libspeex/bits.c
++++ b/libspeex/bits.c
+@@ -174,7 +174,7 @@ EXPORT void speex_bits_read_whole_bytes(SpeexBits *bits, const char *chars, int
+          }
+       } else {
+          speex_warning("Do not own input buffer: truncating oversize input");
+-         nchars=bits->buf_size;
++         nchars=bits->buf_size-(bits->nbBits>>LOG2_BITS_PER_CHAR)-1;
+       }
+    }
+ 
+-- 
+2.55.0
+
