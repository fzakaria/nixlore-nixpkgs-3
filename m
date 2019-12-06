From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reptyr: build hangs on master
Date: Fri, 06 Dec 2019 02:31:05 +0000
Message-ID: <75076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75076
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, reptyr is hanging:
@lopsided98 
```
❯ nix-shell -p reptyr
these derivations will be built:
  /nix/store/jg6s9x57if1fa862pa31m62y8r2cjyhl-reptyr-0.7.0.drv
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kmzigdidq84lhrkwgm435m62x72xqvxh-bash-interactive-4.4-p23-dev
copying path '/nix/store/kmzigdidq84lhrkwgm435m62x72xqvxh-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
building '/nix/store/jg6s9x57if1fa862pa31m62y8r2cjyhl-reptyr-0.7.0.drv'...
unpacking sources
unpacking source archive /nix/store/iw9psjmabymg21awllkc3f1c7k8wvbyq-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash PREFIX= DESTDIR=\$\(out\)
gcc -Wall -Werror -D_GNU_SOURCE -g    -c -o reptyr.o reptyr.c
gcc -Wall -Werror -D_GNU_SOURCE -g    -c -o reallocarray.o reallocarray.c
gcc -Wall -Werror -D_GNU_SOURCE -g    -c -o attach.o attach.c
gcc -Wall -Werror -D_GNU_SOURCE -g    -c -o platform/linux/linux_ptrace.o platform/linux/linux_ptrace.c
gcc -Wall -Werror -D_GNU_SOURCE -g    -c -o platform/linux/linux.o platform/linux/linux.c
gcc   reptyr.o reallocarray.o attach.o platform/linux/linux_ptrace.o platform/linux/linux.o   -o reptyr
running tests
check flags: SHELL=/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash PREFIX= DESTDIR=\$\(out\) VERBOSE=y test
gcc -Wall -Werror -D_GNU_SOURCE -g    -c -o test/victim.o test/victim.c
gcc   test/victim.o   -o test/victim
python2 test/basic.py
hello
ECHO: hello
world
[+] Checking for problematic process group members...
[+] Making sure we have permission to attach...
[+] Using tty: /dev/pts/2
world
[-] Timed out waiting for child stop.
[+] Allocated scratch page: 7ffff7e18000
[+] Looking up fds for tty in child.
[+] Resolved child tty: 8800
[-] Unable to stat /dev/console
[+] Found an alias for the tty: 0
[+] Found an alias for the tty: 1
[+] Found an alias for the tty: 2
[+] Opened the new tty in the child: 3
[+] Set the controlling tty
ECHO: world
final

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75076
