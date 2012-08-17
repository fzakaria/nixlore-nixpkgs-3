From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samba: reduce bloat by linking dynamically
Date: Fri, 17 Aug 2012 20:15:17 +0000
Message-ID: <110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba is insanely bloated:
```
$ nix-build -A samba
/nix/store/i8qvmdq9b3q38ma8w0y04jzgf32xavd2-samba-3.6.7

$ du -sch ./result/
110M    ./result/

$ ls -l ./result/bin/
total 72872
-r-xr-xr-x 1 root nixbld 1862096 Dec 31  1969 eventlogadm
-r-xr-xr-x 1 root nixbld    4641 Dec 31  1969 findsmb
-r-xr-xr-x 1 root nixbld 8219864 Dec 31  1969 net
-r-xr-xr-x 1 root nixbld 1593640 Dec 31  1969 nmblookup
-r-xr-xr-x 1 root nixbld 3070992 Dec 31  1969 ntlm_auth
-r-xr-xr-x 1 root nixbld 2024040 Dec 31  1969 pdbedit
...
```
The main reason seems to be that the binaries in bin and sbin are statically linked against libsmbclient and libnetapi, even though we build dynamic versions of those.

The Samba source code says:
```
# WORKAROUND:
#   until we have organized other internal subsystems (as util, registry
#   and smbconf) into shared libraries, we CAN NOT link libnetapi
#   dynamically to samba programs.
#
LINK_LIBNETAPI=STATIC

LINK_LIBSMBCLIENT=STATIC
```
so it's not clear if dynamic linking is currently safe. However, https://bugs.archlinux.org/task/24678 suggests that using Samba's alternative "waf"-based build system does the right thing. So maybe we should investigate that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110
