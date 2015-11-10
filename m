From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iops: don't build on darwin
Date: Tue, 10 Nov 2015 16:32:55 +0000
Message-ID: <10942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10942
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe it just works on linux, then i will update the platforms.
```
building path(s) ‘/nix/store/bm397jfz3bf6nhb53gg36434qhfay3cf-iops-0.1’
unpacking sources
unpacking source archive /nix/store/qy4dki729d8cdx87gik7kdnx0xjh5fvh-iops-0.1.tgz
source root is iops-0.1
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/jxbyzscwyrrhcd2nn7hw71inbrz1zvng-bash-4.3-p42/bin/bash
clang -DVERSION=\"0.1\" -g -Wall -pedantic    -c -o error.o error.c
clang -DVERSION=\"0.1\" -g -Wall -pedantic    -c -o iops.o iops.c
iops.c:59:3: error: unknown type name 'off64_t'; did you mean 'off_t'?
                off64_t off;
                ^~~~~~~
                off_t
/nix/store/42bq2nn6lk6bcq8casvh3yx33xfzmz7k-Libsystem-1197.1.1/include/sys/_types/_off_t.h:30:25: note: 'off_t' declared here
typedef __darwin_off_t          off_t;
                                ^
iops.c:64:20: error: expected ')'
                        off = ((off64_t)lrand48()) << (off64_t)30 + (off64_t)lrand48();
                                        ^
iops.c:64:10: note: to match this '('
                        off = ((off64_t)lrand48()) << (off64_t)30 + (off64_t)lrand48();
                              ^
iops.c:64:12: error: use of undeclared identifier 'off64_t'
                        off = ((off64_t)lrand48()) << (off64_t)30 + (off64_t)lrand48();
                                ^
iops.c:64:35: error: use of undeclared identifier 'off64_t'
                        off = ((off64_t)lrand48()) << (off64_t)30 + (off64_t)lrand48();
                                                       ^
iops.c:65:20: error: use of undeclared identifier 'off64_t'
                        off %= (size - (off64_t)4096);
                                        ^
iops.c:69:11: error: use of undeclared identifier 'off64_t'
                off &= (off64_t)~((off64_t)4095);
                        ^
iops.c:71:7: warning: implicit declaration of function 'lseek64' is invalid in C99 [-Wimplicit-function-declaration]
                if (lseek64(fd, off, SEEK_SET) == (off64_t)-1)
                    ^
iops.c:71:38: error: use of undeclared identifier 'off64_t'
                if (lseek64(fd, off, SEEK_SET) == (off64_t)-1)
                                                   ^
1 warning and 7 errors generated.
<builtin>: recipe for target 'iops.o' failed
make: *** [iops.o] Error 1
builder for ‘/nix/store/0afvf1vri4lw3svrs3mpxx5g5nzfqnf6-iops-0.1.drv’ failed with exit code 2
error: build of ‘/nix/store/0afvf1vri4lw3svrs3mpxx5g5nzfqnf6-iops-0.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10942
