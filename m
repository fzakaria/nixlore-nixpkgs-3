From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbsd: update darwin.patch
Date: Sun, 13 Oct 2019 17:42:06 +0000
Message-ID: <71087.patch.0a13901f1630@nixpkgs.nixlore.dev>
In-Reply-To: <71087@nixpkgs.nixlore.dev>
References: <71087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71087/commits/0a13901f163009a438c027b5b2fca6df6cea1678
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix multiple version map flags
---
 pkgs/development/libraries/libbsd/darwin.patch | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libbsd/darwin.patch b/pkgs/development/libraries/libbsd/darwin.patch
index c3319868761a..340eb47a6301 100644
--- a/pkgs/development/libraries/libbsd/darwin.patch
+++ b/pkgs/development/libraries/libbsd/darwin.patch
@@ -205,10 +205,10 @@ index 0000000..9851f32
 +
 +]) dnl AX_CHECK_VSCRIPT
 diff --git a/src/Makefile.am b/src/Makefile.am
-index 8384b92..2ca6f1b 100644
+index 8384b92..e2c8e15 100644
 --- a/src/Makefile.am
 +++ b/src/Makefile.am
-@@ -65,8 +65,14 @@ libbsd_la_LIBADD = \
+@@ -65,8 +65,11 @@ libbsd_la_LIBADD = \
  	$(ARC4RANDOM_ATFORK_LIBS) \
  	$(nil)
  libbsd_la_LDFLAGS = \
@@ -217,9 +217,6 @@ index 8384b92..2ca6f1b 100644
 +if HAVE_VSCRIPT
 +libbsd_la_LDFLAGS += $(VSCRIPT_LDFLAGS),@srcdir@/libbsd.map
 +endif
-+if HAVE_VSCRIPT_COMPLEX
-+libbsd_la_LDFLAGS += $(VSCRIPT_LDFLAGS),@srcdir@/libbsd.map
-+endif
 +
  libbsd_la_SOURCES = \
  	arc4random.c \
