From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxPython build fails on staging
Date: Tue, 29 Jan 2019 01:57:41 +0000
Message-ID: <54865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54865
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix run python27Packages.wxPython -f /home/davidak/nixpkgs
builder for '/nix/store/wgdlcajz4qxk2gj0hxi6pml0j83n9lwx-python2.7-wxPython-3.0.2.0.drv' failed with exit code 1; last 10 log lines:
  creating build/temp.linux-x86_64-2.7
  creating build/temp.linux-x86_64-2.7/src
  creating build/temp.linux-x86_64-2.7/src/gtk
  gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DSWIG_TYPE_TABLE=_wxPython_table -DSWIG_PYTHON_OUTPUT_TUPLE -DSWIG_PYTHON_SILENT_MEMLEAK -DWXP_USE_THREAD=1 -UNDEBUG -D_FILE_OFFSET_BITS=64 -DWXUSINGDLL -D__WXGTK__ -Iinclude -Isrc -I/nix/store/08b86irrfzbd7i44ca5q70b5zkrii862-wxwidgets-3.0.4/lib/wx/include/gtk2-unicode-3.0 -I/nix/store/08b86irrfzbd7i44ca5q70b5zkrii862-wxwidgets-3.0.4/include/wx-3.0 -I/nix/store/xf0hc6qv8p8980f8r9xzda57qq6nvq5q-python-2.7.15/include/python2.7 -c src/helpers.cpp -o build/temp.linux-x86_64-2.7/src/helpers.o -pthread -O3
  cc1plus: warning: command line option '-Wstrict-prototypes' is valid for C/ObjC but not for C++
  src/helpers.cpp:29:10: fatal error: gtk/gtk.h: No such file or directory
   #include <gtk/gtk.h>
            ^~~~~~~~~~~
  compilation terminated.
  error: command 'gcc' failed with exit status 1
[0 built (1 failed)]
error: build of '/nix/store/wgdlcajz4qxk2gj0hxi6pml0j83n9lwx-python2.7-wxPython-3.0.2.0.drv' failed
```
### Steps to reproduce

`nix run python27Packages.wxPython -f /home/davidak/nixpkgs`

where nixpkgs is the staging branch at 6f6900495d1a72f172115e761c4fde8be98ef619

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.8291376 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1829.0396345b794, nixos-hardware, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54865
