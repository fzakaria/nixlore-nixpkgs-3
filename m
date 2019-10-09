From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Remove which validation
Date: Wed, 09 Oct 2019 22:44:32 +0000
Message-ID: <70885.patch.9c6bd6f50f66@nixpkgs.nixlore.dev>
In-Reply-To: <70885@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885/commits/9c6bd6f50f66c2dd650609d63233e7750a96634f
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix         |  9 ++-------
 .../tools/cd-dvd/srt-to-vtt-cl/fix-validation.patch | 13 +++++++++++++
 .../cd-dvd/srt-to-vtt-cl/fix-which-command.patch    |  8 --------
 3 files changed, 15 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-validation.patch
 delete mode 100644 pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch

diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
index 6ddef85df033..ffe5e38d5807 100644
--- a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, which, substituteAll }:
+{ stdenv, fetchFromGitHub, substituteAll }:
 
 stdenv.mkDerivation rec {
   pname = "srt-to-vtt-cl";
@@ -11,14 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "0qxysj08gjr6npyvg148llmwmjl2n9cyqjllfnf3gxb841dy370n";
   };
 
-  buildInputs = [
-    which
-  ];
-
   patches = [
     (substituteAll {
-      src = ./fix-which-command.patch;
-      inherit which;
+      src = ./fix-validation.patch;
     })
   ];
 
diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-validation.patch b/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-validation.patch
new file mode 100644
index 000000000000..abddae6d0719
--- /dev/null
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-validation.patch
@@ -0,0 +1,13 @@
+--- a/Makefile
++++ b/Makefile
+@@ -1,9 +1,4 @@
+-ERR = $(shell which clang++ >/dev/null; echo $$?)
+-ifeq "$(ERR)" "0"
+-	CXX ?= clang++
+-else
+-	CXX ?= g++
+-endif
++CXX ?= g++
+ CXXFLAGS = -std=c++11 -O2 -MMD -I ./deps
+ OBJECTS := src/text_encoding_detect.o src/Utils.o src/Converter.o src/main.o
+ DEPENDS := $(OBJECTS:.o=.d)
diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch b/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch
deleted file mode 100644
index 661c2ab56baf..000000000000
--- a/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/Makefile
-+++ b/Makefile
-@@ -1,4 +1,4 @@
--ERR = $(shell which clang++ >/dev/null; echo $$?)
-+ERR = $(shell @which@/bin/which clang++ >/dev/null; echo $$?)
- ifeq "$(ERR)" "0"
- 	CXX ?= clang++
- else
