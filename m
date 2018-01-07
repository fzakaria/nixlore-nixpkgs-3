From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Sun, 07 Jan 2018 23:06:23 +0000
Message-ID: <30882.c355860653@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-355860653
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For lack of a better public place to put this, here's a small patch to fix flex when rebasing these changes onto master.
```patch
From 7b3ae3abc608d68e7cc0fa914a7ae684ee0a48cd Mon Sep 17 00:00:00 2001
From: Will Dietz <w@wdtz.org>
Date: Sun, 7 Jan 2018 16:47:54 -0600
Subject: [PATCH] flex: patch around attempt to regen manpage, fix cross

---
 pkgs/development/tools/parsing/flex/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 0b431296611..0b4d8cbfc56 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -29,10 +29,11 @@ stdenv.mkDerivation rec {
   '';
 
   crossAttrs = {
-
     # disable tests which can't run on build machine
     postPatch = ''
-      substituteInPlace Makefile.in --replace "tests" " ";
+      substituteInPlace Makefile.in --replace "tests" " "
+
+      substituteInPlace doc/Makefile.am --replace 'flex.1: $(top_srcdir)/configure.ac' 'flex.1: '
     '';
 
     preConfigure = ''
-- 
2.15.1
```
