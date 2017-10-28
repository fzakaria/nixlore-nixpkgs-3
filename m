From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] gperf: Drop bit of patch that was already applied?
Date: Sat, 28 Oct 2017 00:07:12 +0000
Message-ID: <30882.patch.5905d293769e@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/5905d293769e3b4b676d98868a8c5630ce6999fb
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/gperf/fix-configure.patch            | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/tools/misc/gperf/fix-configure.patch b/pkgs/development/tools/misc/gperf/fix-configure.patch
index 21e20eb0592e..4998f8814576 100644
--- a/pkgs/development/tools/misc/gperf/fix-configure.patch
+++ b/pkgs/development/tools/misc/gperf/fix-configure.patch
@@ -11,19 +11,6 @@ index c4279dc..49ffe06 100644
                        dnl sets variables INSTALL, INSTALL_DATA, INSTALL_PROGRAM
  dnl
  dnl           That's it.
-diff --git a/lib/Makefile.in b/lib/Makefile.in
-index b7b96ee..fd819ef 100644
---- a/lib/Makefile.in
-+++ b/lib/Makefile.in
-@@ -41,7 +41,7 @@ CXXCPP = @CXXCPP@
- # Both C and C++ compiler
- OBJEXT = @OBJEXT@
- # Other
--AR = ar
-+AR = @AR@
- AR_FLAGS = rc
- RANLIB = @RANLIB@
- MV = mv
 diff --git a/lib/configure.ac b/lib/configure.ac
 index b3df1cd..abc469a 100644
 --- a/lib/configure.ac
