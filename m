From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutt lacking useful default configuration for S/MIME and GnuPG
Date: Thu, 02 Nov 2017 22:44:38 +0000
Message-ID: <31102.c341580002@nixpkgs.nixlore.dev>
In-Reply-To: <31102@nixpkgs.nixlore.dev>
References: <31102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31102#issuecomment-341580002
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure debian is sourcing a different file?
Looking at the the [source](https://anonscm.debian.org/cgit/pkg-mutt/mutt.git) the files are installed into `/etc/Muttrc.d` and then loaded.
```
$ ack 'Muttrc\.d'

debian/mutt.install
14:contrib/gpg.rc           etc/Muttrc.d
15:contrib/smime.rc	    etc/Muttrc.d
16:debian/extra/rc/*.rc     etc/Muttrc.d

debian/extra/lib/source-muttrc.d
3:for rc in /etc/Muttrc.d/*.rc; do
```

The `gpg.rc` is (almost) identical to the one in the samples
```
$ diff -u /nix/store/2z600bzpx2a7v8jw44mv3glggvd5mdbf-mutt-1.9.1/share/doc/mutt/samples/gpg.rc mutt/contrib/gpg.rc

--- /nix/store/2z600bzpx2a7v8jw44mv3glggvd5mdbf-mutt-1.9.1/share/doc/mutt/samples/gpg.rc	1970-01-01 01:00:01.000000000 +0100
+++ mutt/contrib/gpg.rc	2017-11-02 23:29:50.200398656 +0100
@@ -1,11 +1,9 @@
 # -*-muttrc-*-
 #
 # Command formats for gpg.
-# 
-# This version uses gpg-2comp from 
-#   http://70t.de/download/gpg-2comp.tar.gz
 #
-# $Id$
+# This version uses gpg-2comp from
+#   http://70t.de/download/gpg-2comp.tar.gz
 #
 # %p    The empty string when no passphrase is needed,
 #       the string "PGPPASSFD=0" if one is needed.

```

It could be patched but I'm not sure.
