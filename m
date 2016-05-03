From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unarj probably vulnerable to buffer overflows, directory traversal
Date: Tue, 03 May 2016 14:47:11 +0000
Message-ID: <7332.c216552192@nixpkgs.nixlore.dev>
In-Reply-To: <7332@nixpkgs.nixlore.dev>
References: <7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7332#issuecomment-216552192
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we're not vulnerable to CVE-2015-2782:

> ~$ unarj t [crash.arj](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=774015)
> UNARJ (Demo version) 2.65 Copyright (c) 1991-2002 ARJ Software, Inc.
> 
> Processing archive: crash.arj
> Archive created: 2022-04-30 17:36:10, modified: 2022-04-30 17:36:10
> Testing    limerick                   (|)
> Bad file data

I also can't reproduce CVE-2015-0556, but that might be due to lack of trying harder:

> ~$ unarj x [traversal-dirsymlink.arj](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=774434)
> UNARJ (Demo version) 2.65 Copyright (c) 1991-2002 ARJ Software, Inc.
> 
> Processing archive: traversal-dirsymlink.arj
> Archive created: 2022-05-06 25:54:62, modified: 2022-05-06 25:54:62
> Unsupported version: 11, Skipped tmp
> Can't open tmp/moo
>    0 file(s)
> 
> Found     2 error(s)!

CVE-2015-0557, however, does what it says on the tin:

> ~$ unarj x [traversal-slash-slash.arj](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=774435)
> UNARJ (Demo version) 2.65 Copyright (c) 1991-2002 ARJ Software, Inc.
> 
> Processing archive: traversal-slash-slash.arj
> Archive created: 2022-05-06 26:09:08, modified: 2022-05-06 26:09:08
> Extracting //tmp/moo                  CRC OK
>    1 file(s)
> 
> ~$ ls -l /tmp/moo 
> -rw-r--r-- 1 nckx nckx 4 May  7  2022 /tmp/moo

I can only find ready-to-use patches for arj, which we don't package, not for _un_arj.
