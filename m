From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils doesn't cross compile
Date: Tue, 27 Nov 2018 17:52:04 +0000
Message-ID: <51126.c442154114@nixpkgs.nixlore.dev>
In-Reply-To: <51126@nixpkgs.nixlore.dev>
References: <51126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51126#issuecomment-442154114
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is below:

```
[void@fermat:~/nixpkgs/pkgs/tools/filesystems/jfsutils]$ cat ar-fix.patch 
--- jfsutils-1.1.15/configure.in.orig	2018-11-27 20:46:55.830242385 +0300
+++ jfsutils-1.1.15/configure.in	2018-11-27 20:47:00.596307630 +0300
@@ -15,6 +15,7 @@
 AC_PATH_PROG(LN, ln, ln)
 AC_PROG_LN_S
 AC_PROG_RANLIB
+AM_PROG_AR
 
 dnl Checks for header files.
 AC_HEADER_STDC
```

and 
```
  patches = [ ./types.patch ./hardening-format.patch ./ar-fix.patch ];

  nativeBuildInputs = [ autoreconfHook ];
```
