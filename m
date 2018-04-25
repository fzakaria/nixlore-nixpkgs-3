From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ecryptfs nixos test fails due to ecryptfs-migrate-home failure
Date: Wed, 25 Apr 2018 22:21:14 +0000
Message-ID: <39510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39510
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ecryptfs-migrate-home` checks that no files are open in the home directory prior to encrypting it using `lsof +D ~` (see https://github.com/dustinkirkland/ecryptfs-utils/blob/master/src/utils/ecryptfs-migrate-home#L125-L132) and somehow a change in 6c064e6b1f3 … 2483a0d0c19 has broken that invariant.

Unfortunately that commit range is quite big and includes glibc 2.27 as well as systemd 238 and 1500 other commits..

### Hydra log

https://hydra.nixos.org/build/72699464/nixlog/41

### Steps to reproduce
```
$ nix-build '<nixpkgs/nixos/tests/ecryptfs.nix>'
…
machine: must succeed: echo foobar | ecryptfs-migrate-home -u alice
machine# INFO:  Checking disk space, this may take a few moments.  Please be patient.
machine# INFO:  Checking for open files in /home/alice
machine# INFO:  The following files are in use:
machine# ERROR:  Cannot proceed.
machine: exit status 1
machine: output:
    COMMAND   PID USER   FD   TYPE DEVICE SIZE/OFF NODE NAME
    sh        713 root    0r   CHR  229,0      0t0 8345 /dev/hvc0
    sh        713 root    1w   CHR  229,0      0t0 8345 /dev/hvc0
    sh        835 root    0r   CHR  229,0      0t0 8345 /dev/hvc0
    sh        835 root    1w   CHR  229,0      0t0 8345 /dev/hvc0
    .ecryptfs 837 root    1w   CHR  229,0      0t0 8345 /dev/hvc0
    sed       860 root    1w   CHR  229,0      0t0 8345 /dev/hvc0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39510
