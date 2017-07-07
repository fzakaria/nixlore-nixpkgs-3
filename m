From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unzip: Use less lines of context in patch so NLS patch commutes
Date: Fri, 07 Jul 2017 15:29:33 +0000
Message-ID: <27214.patch.7db861a19a43@nixpkgs.nixlore.dev>
In-Reply-To: <27214@nixpkgs.nixlore.dev>
References: <27214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27214/commits/7db861a19a43d8bb1b1970ce0a7fb7709904390f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #27207
---
 pkgs/tools/archivers/unzip/dont-hardcode-cc.patch | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/archivers/unzip/dont-hardcode-cc.patch b/pkgs/tools/archivers/unzip/dont-hardcode-cc.patch
index 15dbbfe4c533..ea2a7df9564c 100644
--- a/pkgs/tools/archivers/unzip/dont-hardcode-cc.patch
+++ b/pkgs/tools/archivers/unzip/dont-hardcode-cc.patch
@@ -1,6 +1,6 @@
 --- a/unix/Makefile
 +++ b/unix/Makefile
-@@ -42,9 +42,9 @@
+@@ -42,6 +42,6 @@
  # such as -DDOSWILD).
  
  # UnZip flags
@@ -9,6 +9,3 @@
  LD = $(CC)#	must match, else "unresolved symbol:  ___main" is possible)
 -AS = as
 +AS ?= as
- LOC = $(D_USE_BZ2) $(LOCAL_UNZIP)
- AF = $(LOC)
- CFLAGS = -O
