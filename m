From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build binutils on OS X
Date: Sat, 03 May 2014 01:09:53 +0000
Message-ID: <2477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2477
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just broke within the last couple of days, but now when I try to build binutils I get:

```
building nm.o
gcc -DHAVE_CONFIG_H -I.  -I. -I. -I../bfd -I./../bfd -I./../include -I./../intl -DLOCALEDIR="\"/nix/store/2f94ydwdhdnayzri8b67gwf20rzqyk2i-binutils-2.23.1/share/locale\"" -Dbin_dummy_emulation=bin_vanilla_emulation  -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Werror -g -O2 -MT nm.o -MD -MP -MF .deps/nm.Tpo -c -o nm.o nm.c
nm.c: In function 'main':
nm.c:1697:7: error: 'sbrk' is deprecated (declared at /usr/include/unistd.h:582) [-Werror=deprecated-declarations]
       char *lim = (char *) sbrk (0);
       ^
cc1: all warnings being treated as errors
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2477
