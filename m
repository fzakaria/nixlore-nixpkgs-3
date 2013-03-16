From: "frozenQueue" <frozenQueue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl-5.16.2: configure fails
Date: Sat, 16 Mar 2013 06:42:21 +0000
Message-ID: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386
X-GitHub-Login: frozenQueue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I'm running a local (non-root) installation of nix 1.3, on a Gentoo amd64 PC. I am attempting to install tig-1.1, but the perl-5.16.2 build fails with the following output:
## quote:

Checking your choice of C compiler and flags for coherency...
I've tried to compile and run the following simple program:
# include <stdio.h>

int main() { printf("Ok\n"); return(0); }

I used the command:
```
gcc -o try -O2 -fno-strict-aliasing -pipe -I/scratch/cmhoward/nixstore/4scwgx5dzq1801704xvrpp3libnwax7h-bootstrap-glibc/include -L/scratch/cmhoward/nixstore/4scwgx5dzq1801704xvrpp3libnwax7h-bootstrap-glibc/lib try.c -lnsl -lgdbm -ldb -ldl -lm -lcrypt -lutil -lc -lgdbm_compat
 ./try
```
and I got the following output:

/scratch/cmhoward/nixstore/8ikcmzcgwp46sa17i4qvhs52nmz0q9sg-bootstrap-tools/bin/ld: cannot find -lgdbm
collect2: ld returned 1 exit status
I can't compile the test program.
(The supplied flags or libraries might be incorrect.)

You have a BIG problem.  Shall I abort Configure [y]
Ok.  Stopping Configure.
## [q[qbuilder for `/scratch/cmhoward/nixstore/gdganpa8myv41wbbjr4adrmsx96bnh1l-perl-5.16.2.drv' failed with exit code 1

I will provide more information about my system upon request. For what it is worth, gdbm-1.8.3 lib is installed on my Gentoo system:
## code:

$ ls /usr/lib/libgdbm*
/usr/lib/libgdbm.a          /usr/lib/libgdbm_compat.so        /usr/lib/libgdbm.la    /usr/lib/libgdbm.so.3.0.0
/usr/lib/libgdbm_compat.a   /usr/lib/libgdbm_compat.so.3      /usr/lib/libgdbm.so
## /usr/lib/libgdbm_compat.la  /usr/lib/libgdbm_compat.so.3.0.0  /usr/lib/libgdbm.so.3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386
