From: "reckbo" <reckbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bash sources /etc/bashrc
Date: Wed, 13 Jul 2016 04:36:34 +0000
Message-ID: <16907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16907
X-GitHub-Login: reckbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Why is bash built with

```
NIX_CFLAGS_COMPILE = ''
-DSYS_BASHRC="/etc/bashrc"
...
```

by default?  The reason I ask is that 1) it reduces purity, and 2) I have nix installed in a cluster environment with no root access, and their /etc/bashrc pollutes my environment -- for example it sets LD_LIBRARY_PATH, which in turn breaks packages such as sed and coreutils (see
errors below). 
## Reproducible Steps

```
# below will source '/etc/bashrc' by default
bash
nix-shell
```

Workarounds are:

```
bash --norc
nix-shell --run 'bash --norc'
```
## Errors caused by invasive /etc/bashrc

```
bash: shopt: progcomp: invalid shell option name
sed: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by sed)
bash: sed: command not found
bash: uname: No such file or directory
bash: grep: No such file or directory
bash: sed: No such file or directory
bash: sed: No such file or directory
bash: sed: No such file or directory
bash: sed: No such file or directory
bash: complete: No such file or directory
bash: perl: No such file or directory
bash: uname: No such file or directory
bash: rm: command not found
/data/pnl/soft/nix/store/mjdmg9yslbc5r9176vkpv0vd6k94y7vx-coreutils-8.25/bin/coreutils: /lib64/libc.so.6: version `GLIBC_2.15' not found (required by /data/pnl/soft/nix/store/mjdmg9yslbc5r9176vkpv0vd6k94y7vx-coreutils-8.25/bin/coreutils)
/data/pnl/soft/nix/store/mjdmg9yslbc5r9176vkpv0vd6k94y7vx-coreutils-8.25/bin/coreutils: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /data/pnl/soft/nix/store/mjdmg9yslbc5r9176vkpv0vd6k94y7vx-coreutils-8.25/bin/coreutils)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16907
