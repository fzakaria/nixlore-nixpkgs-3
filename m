From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: relocation error
Date: Mon, 23 Mar 2020 17:06:17 +0000
Message-ID: <83228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83228
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I get a similar error to https://github.com/NixOS/nixpkgs/issues/79954#issue-564351868 when attempting to run `zoom-us`. Tested on Ubuntu 18.04.

**To Reproduce**
Steps to reproduce the behavior:
```
> zoom-us 
/nix/store/828g2nqfgivscv79xykkmgjk0znll08l-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
ZoomLauncher started.
cmd line: 
CreateReportChannel bp_server_fd=4
sh: relocation error: /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0: symbol __write_nocancel version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
$HOME =  
Can't load/.config/zoomus.conf
export SSB_HOME=/.zoom; export QSG_INFO=1; export LD_LIBRARY_PATH=/nix/store/ayyx83fjsfjmld9h8hc8591hymh0wja9-zoom-us-3.5.352596.0119/share/zoom-us; export BREAKPAD_CLIENT_FD=3; /nix/store/ayyx83fjsfjmld9h8hc8591hymh0wja9-zoom-us-3.5.352596.0119/share/zoom-us/zoom "" 
sh: relocation error: /nix/store/sc7lh1dhvd7fg28d7dxwsqzfcinnr6j5-glibc-2.30/lib/libpthread.so.0: symbol __write_nocancel version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
success to create child process,status is 32512.
zoom exited normally.
Something went wrong while running zoom,exit code is 127.
ZoomLauncher exit.
```

I also tried `nixGLNvidia zoom-us` but got same error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83228
