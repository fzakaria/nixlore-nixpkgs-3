From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lsof fails to build on darwin
Date: Sat, 12 Apr 2014 15:18:28 +0000
Message-ID: <2219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2219
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this output:
```
cc  -DHASIPv6=1  -DLINUXV=131000 -DHASIPv6 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE64_SOURCE -DHAS_STRFTIME -DLSOF_VSTR=\"13.1.0\"    -O   -c -o dfile.o dfile.c
In file included from lsof.h:195:0,
                 from dfile.c:39:
dlsof.h:45:20: fatal error: malloc.h: No such file or directory
 #include <malloc.h>
                    ^
compilation terminated.
```
This is blocking me from getting `git-annex` to build, among other problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2219
