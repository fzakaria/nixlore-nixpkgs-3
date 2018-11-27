From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reiserfsprogs doesn't cross compile
Date: Tue, 27 Nov 2018 18:37:29 +0000
Message-ID: <51132.c442168888@nixpkgs.nixlore.dev>
In-Reply-To: <51132@nixpkgs.nixlore.dev>
References: <51132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51132#issuecomment-442168888
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[void@fermat:~/nixpkgs/pkgs/tools/filesystems/reiserfsprogs]$ cat ar-fix.patch 
--- ./configure.ac.orig	2018-11-27 21:32:41.381756985 +0300
+++ ./configure.ac	2018-11-27 21:32:45.492820897 +0300
@@ -21,6 +21,7 @@
 AC_PROG_LN_S
 AC_PROG_MAKE_SET
 AC_PROG_RANLIB
+AM_PROG_AR
 
 dnl Checks for libraries.
 

```
and 
``` 
  patches = [ ./ar-fix.patch ];
  nativeBuildInputs = [ autoreconfHook ];
```

These seem to fix the problem.
