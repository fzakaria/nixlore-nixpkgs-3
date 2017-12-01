From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tortoisehg: completely broken
Date: Fri, 01 Dec 2017 22:58:33 +0000
Message-ID: <32245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32245
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
tortoisehg immediately exits, without displaying any GUI.

### Steps to reproduce
```
$ nix-env -i tortoisehg
$ thg
$
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 17.09.2253.559ebb7ed02 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(user): `""`
 - channels(root): `"nixos-17.09.2253.559ebb7ed02"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

`strace thg` ends with:

```
...
open("/run/opengl-driver/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/g1g31ah55xdia1jdqabv1imf6mcw0nb1-glibc-2.25-49/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/tls/x86_64/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/tls/x86_64", 0x7ffee3545890) = -1 ENOENT (No such file or directory)
open("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/tls/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/tls", 0x7ffee3545890) = -1 ENOENT (No such file or directory)
open("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/x86_64/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/x86_64", 0x7ffee3545890) = -1 ENOENT (No such file or directory)
open("/nix/store/y7czppi8z7bcymax9ahx0s837pgzzi49-ncurses-6.0-20170902/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = 13
read(13, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20f\1\0\0\0\0\0"..., 832) = 832
fstat(13, {st_mode=S_IFREG|0555, st_size=491136, ...}) = 0
mmap(NULL, 2547032, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 13, 0) = 0x7fa165320000
mprotect(0x7fa165389000, 2093056, PROT_NONE) = 0
mmap(0x7fa165588000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 13, 0x68000) = 0x7fa165588000
close(13)                               = 0
mprotect(0x7fa165588000, 20480, PROT_READ) = 0
mprotect(0x7fa16579f000, 4096, PROT_READ) = 0
close(12)                               = 0
stat("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/curses", 0x7ffee3545580) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/curses.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/cursesmodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/curses.py", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/curses.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/wrapper", 0x7ffee3545580) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/wrapper.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/wrappermodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/wrapper.py", O_RDONLY) = 12
fstat(12, {st_mode=S_IFREG|0444, st_size=1681, ...}) = 0
open("/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/lib/python2.7/curses/wrapper.pyc", O_RDONLY) = 13
fstat(13, {st_mode=S_IFREG|0444, st_size=1320, ...}) = 0
read(13, "\3\363\r\n\0\0\0\0c\0\0\0\0\0\0\0\0\2\0\0\0@\0\0\0s\37\0\0\0d\0"..., 4096) = 1320
fstat(13, {st_mode=S_IFREG|0444, st_size=1320, ...}) = 0
read(13, "", 4096)                      = 0
close(13)                               = 0
close(12)                               = 0
close(11)                               = 0
close(10)                               = 0
stat("/nix/store/grk6f933x4v8nzjq7s6pp5fk1b856n8x-tortoisehg-4.1.1/lib/python2.7/site-packages/tortoisehg/hgqt/hgext", 0x7ffee3546e90) = -1 ENOENT (No such file or directory)
open("/nix/store/grk6f933x4v8nzjq7s6pp5fk1b856n8x-tortoisehg-4.1.1/lib/python2.7/site-packages/tortoisehg/hgqt/hgext.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/grk6f933x4v8nzjq7s6pp5fk1b856n8x-tortoisehg-4.1.1/lib/python2.7/site-packages/tortoisehg/hgqt/hgextmodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/grk6f933x4v8nzjq7s6pp5fk1b856n8x-tortoisehg-4.1.1/lib/python2.7/site-packages/tortoisehg/hgqt/hgext.py", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/grk6f933x4v8nzjq7s6pp5fk1b856n8x-tortoisehg-4.1.1/lib/python2.7/site-packages/tortoisehg/hgqt/hgext.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
stat("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
stat("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext/color", 0x7ffee3546e90) = -1 ENOENT (No such file or directory)
open("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext/color.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext/colormodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext/color.py", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/i1h8kg8hnbs6sr8jvgxby3fhpg3dzb8r-mercurial-4.3.2/lib/python2.7/site-packages/hgext/color.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
close(9)                                = 0
write(3, "\1\0\0\0\0\0\0\0", 8)         = 8
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa178f05920}, {sa_handler=0x7fa179228ef0, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa178f05920}, 8) = 0
write(5, "@", 1)                        = 1
close(5)                                = 0
close(4)                                = 0
rt_sigaction(SIGCHLD, NULL, {sa_handler=0x7fa16e90c070, sa_mask=[], sa_flags=SA_RESTORER|SA_SIGINFO|SA_NOCLDSTOP, sa_restorer=0x7fa178f05920}, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa178f05920}, NULL, 8) = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32245
