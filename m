From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mailutils: use fetchgit to delete vendored files
Date: Sun, 23 Jul 2017 10:49:38 +0000
Message-ID: <27580.patch.d1b729483893@nixpkgs.nixlore.dev>
In-Reply-To: <27580@nixpkgs.nixlore.dev>
References: <27580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27580/commits/d1b72948389354c234a3e49bec3b1ccae7e4356d
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mailutils/default.nix   | 19 +++--
 .../networking/mailutils/readmsg-tests/hdr.at | 36 ---------
 .../mailutils/readmsg-tests/nohdr.at          | 26 -------
 .../mailutils/readmsg-tests/twomsg.at         | 73 -------------------
 .../mailutils/readmsg-tests/weed.at           | 29 --------
 5 files changed, 12 insertions(+), 171 deletions(-)
 delete mode 100644 pkgs/tools/networking/mailutils/readmsg-tests/hdr.at
 delete mode 100644 pkgs/tools/networking/mailutils/readmsg-tests/nohdr.at
 delete mode 100644 pkgs/tools/networking/mailutils/readmsg-tests/twomsg.at
 delete mode 100644 pkgs/tools/networking/mailutils/readmsg-tests/weed.at

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index c5f89e1c012f..026dbb7a4cfa 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, autoreconfHook, automake, dejagnu, gettext, libtool, pkgconfig
+{ stdenv, fetchgit
+, autoconf, automake, bison, dejagnu, flex, gettext, git, libtool, pkgconfig, rsync, wget
 , gdbm, pam, readline, ncurses, gnutls, guile, texinfo, gnum4, sasl, fribidi, nettools
 , gss, mysql }:
 
@@ -7,13 +8,17 @@ stdenv.mkDerivation rec {
   project = "mailutils";
   version = "3.2";
 
-  src = fetchurl {
-    url = "mirror://gnu/${project}/${name}.tar.xz";
-    sha256 = "0zh7xn8yvnw9zkc7gi5290i34viwxp1rn0g1q9nyvmckkvk59lwn";
+  # Official release misses readmsg/tests/hdr.at, so we use git instead:
+  # url = "mirror://gnu/${project}/${name}.tar.xz";
+  src = fetchgit {
+    url = "git://git.savannah.gnu.org/${project}.git";
+    rev = "release-3.2";
+    leaveDotGit = true;  # for ./bootstrap
+    sha256 = "1ixvxk1yv36ak2mgi1gbnr2xzfqz0p73x2lxwxlm1is2d9cvd1kh";
   };
 
   nativeBuildInputs = [
-    autoreconfHook gettext libtool pkgconfig
+    autoconf automake bison flex gettext git libtool pkgconfig rsync wget
   ] ++ stdenv.lib.optional doCheck dejagnu;
 
   buildInputs = [
@@ -33,6 +38,8 @@ stdenv.mkDerivation rec {
     sed -i -e '/chown root:mail/d' \
            -e 's/chmod [24]755/chmod 0755/' \
       */Makefile{.in,.am}
+    git add gnulib
+    bash -ex bootstrap
   '';
 
   configureFlags = [
@@ -41,8 +48,6 @@ stdenv.mkDerivation rec {
   ];
 
   preCheck = ''
-    # Add missing files.
-    cp ${./readmsg-tests}/* readmsg/tests/
     # Disable comsat tests that fail without tty in the sandbox.
     tty -s || echo > comsat/tests/testsuite.at
     # Provide libraries for mhn.
diff --git a/pkgs/tools/networking/mailutils/readmsg-tests/hdr.at b/pkgs/tools/networking/mailutils/readmsg-tests/hdr.at
deleted file mode 100644
index 7c9d5e85c693..000000000000
--- a/pkgs/tools/networking/mailutils/readmsg-tests/hdr.at
+++ /dev/null
@@ -1,36 +0,0 @@
-# This file is part of GNU Mailutils. -*- Autotest -*-
-# Copyright (C) 2007-2012, 2014-2015 Free Software Foundation, Inc.
-#
-# GNU Mailutils is free software; you can redistribute it and/or
-# modify it under the terms of the GNU General Public License as
-# published by the Free Software Foundation; either version 3, or (at
-# your option) any later version.
-#
-# GNU Mailutils is distributed in the hope that it will be useful, but
-# WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
-# General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with GNU Mailutils.  If not, see <http://www.gnu.org/licenses/>.
-
-READMSGTEST([readmsg -h],[hdr],
-[readmsg -h SOMETHING],
-[0],
-[From bar@dontmailme.org  Fri Dec 28 23:28:09 2001
-Received: (from bar@dontmailme.org) 
-	by dontmailme.org id fERKR9N16790
-	for foobar@nonexistent.net; Fri, 28 Dec 2001 22:18:08 +0200
-Date: Fri, 28 Dec 2001 23:28:08 +0200
-From: Bar <bar@dontmailme.org>
-To: Foo Bar <foobar@nonexistent.net>
-Message-Id: <200112232808.fERKR9N16790@dontmailme.org>
-Subject: Re: Jabberwocky
-
-It seems very pretty, but it's *rather* hard to understand!'
-Somehow it seems to fill my head with ideas -- only I don't
-exactly know what they are!  However, SOMEBODY killed SOMETHING:
-that's clear, at any rate...
-
-
-])
diff --git a/pkgs/tools/networking/mailutils/readmsg-tests/nohdr.at b/pkgs/tools/networking/mailutils/readmsg-tests/nohdr.at
deleted file mode 100644
index 4caf85570f1e..000000000000
--- a/pkgs/tools/networking/mailutils/readmsg-tests/nohdr.at
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file is part of GNU Mailutils. -*- Autotest -*-
-# Copyright (C) 2007-2012, 2014-2015 Free Software Foundation, Inc.
-#
-# GNU Mailutils is free software; you can redistribute it and/or
-# modify it under the terms of the GNU General Public License as
-# published by the Free Software Foundation; either version 3, or (at
-# your option) any later version.
-#
-# GNU Mailutils is distributed in the hope that it will be useful, but
-# WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
-# General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with GNU Mailutils.  If not, see <http://www.gnu.org/licenses/>.
-
-READMSGTEST([readmsg -n],[nohdr],
-[readmsg -n SOMETHING],
-[0],
-[It seems very pretty, but it's *rather* hard to understand!'
-Somehow it seems to fill my head with ideas -- only I don't
-exactly know what they are!  However, SOMEBODY killed SOMETHING:
-that's clear, at any rate...
-
-
-])
diff --git a/pkgs/tools/networking/mailutils/readmsg-tests/twomsg.at b/pkgs/tools/networking/mailutils/readmsg-tests/twomsg.at
deleted file mode 100644
index 20af66173d6a..000000000000
--- a/pkgs/tools/networking/mailutils/readmsg-tests/twomsg.at
+++ /dev/null
@@ -1,73 +0,0 @@
-# This file is part of GNU Mailutils. -*- Autotest -*-
-# Copyright (C) 2007-2012, 2014-2015 Free Software Foundation, Inc.
-#
-# GNU Mailutils is free software; you can redistribute it and/or
-# modify it under the terms of the GNU General Public License as
-# published by the Free Software Foundation; either version 3, or (at
-# your option) any later version.
-#
-# GNU Mailutils is distributed in the hope that it will be useful, but
-# WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
-# General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with GNU Mailutils.  If not, see <http://www.gnu.org/licenses/>.
-
-READMSGTEST([readmsg 1 2],[twomsg],
-[1 2],
-[0],
-[Date: Fri, 28 Dec 2001 22:18:08 +0200
-From: Foo Bar <foobar@nonexistent.net>
-To: Bar <bar@dontmailme.org>
-Subject: Jabberwocky
-
-`Twas brillig, and the slithy toves
-Did gyre and gimble in the wabe;
-All mimsy were the borogoves,
-And the mome raths outgrabe.
-
-`Beware the Jabberwock, my son!
-The jaws that bite, the claws that catch!
-Beware the Jujub bird, and shun
-The frumious Bandersnatch!'
-
-He took his vorpal sword in hand:
-Long time the manxome foe he sought --
-So rested he by the Tumtum gree,
-And stood awhile in thought.
-
-And as in uffish thought he stood,
-The Jabberwock, with eyes of flame,
-Came whiffling through the tulgey wook,
-And burbled as it came!
-
-One, two!  One, two!  And through and through
-The vorpal blade went snicker-snack!
-He left it dead, and with its head
-He went galumphing back.
-
-`And has thou slain the Jabberwock?
-Come to my arms, my beamish boy!
-O frabjous day!  Calloh!  Callay!
-He chortled in his joy.
-
-`Twas brillig, and the slithy toves
-Did gyre and gimble in the wabe;
-All mimsy were the borogoves,
-And the mome raths outgrabe.
-
-
-Date: Fri, 28 Dec 2001 23:28:08 +0200
-From: Bar <bar@dontmailme.org>
-To: Foo Bar <foobar@nonexistent.net>
-Subject: Re: Jabberwocky
-
-It seems very pretty, but it's *rather* hard to understand!'
-Somehow it seems to fill my head with ideas -- only I don't
-exactly know what they are!  However, SOMEBODY killed SOMETHING:
-that's clear, at any rate...
-
-
-])
-
diff --git a/pkgs/tools/networking/mailutils/readmsg-tests/weed.at b/pkgs/tools/networking/mailutils/readmsg-tests/weed.at
deleted file mode 100644
index ec82c6ce23b5..000000000000
--- a/pkgs/tools/networking/mailutils/readmsg-tests/weed.at
+++ /dev/null
@@ -1,29 +0,0 @@
-# This file is part of GNU Mailutils. -*- Autotest -*-
-# Copyright (C) 2007-2012, 2014-2015 Free Software Foundation, Inc.
-#
-# GNU Mailutils is free software; you can redistribute it and/or
-# modify it under the terms of the GNU General Public License as
-# published by the Free Software Foundation; either version 3, or (at
-# your option) any later version.
-#
-# GNU Mailutils is distributed in the hope that it will be useful, but
-# WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
-# General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with GNU Mailutils.  If not, see <http://www.gnu.org/licenses/>.
-
-READMSGTEST([readmsg -w],[weed],
-[-w date,subject SOMETHING],
-[0],
-[Date: Fri, 28 Dec 2001 23:28:08 +0200
-Subject: Re: Jabberwocky
-
-It seems very pretty, but it's *rather* hard to understand!'
-Somehow it seems to fill my head with ideas -- only I don't
-exactly know what they are!  However, SOMEBODY killed SOMETHING:
-that's clear, at any rate...
-
-
-])
