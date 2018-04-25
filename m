From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ecryptfs: broken with lsof 4.90
Date: Wed, 25 Apr 2018 17:45:30 +0000
Message-ID: <39496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39496
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`lsof: 4.98 -> 4.90` bump seems to have broken `ecryptfs` on master - it builds but does not work properly. Looks to me like this is a bug in `lsof`, see below. 

Edit: `nixos.tests.ecryptfs` is a blocker for the `nixos-unstable` channel.

`ecryptfs` upstream release is 2 yrs old.
A newer version of `lsof  4.91` is available, I'll try if a bump would solve this.

/cc @shlevy @dtzWill @dezgeg who did the most recent work on `lsof`.

### Steps to reproduce

Run the nixos test `nix-build nixos/tests/ecryptfs.nix` and check test log.
`ecryptfs` fails, claiming open files where there are none.

### Initial analysis

 `ecryptfs` calls `lsof +D /home/alice` on an empty home directory, and `lsof` returns:

```
    COMMAND   PID USER   FD   TYPE DEVICE SIZE/OFF NODE NAME
    sh        679 root    0r   CHR  229,0      0t0 8337 /dev/hvc0
    sh        679 root    1w   CHR  229,0      0t0 8337 /dev/hvc0
    sh        808 root    0r   CHR  229,0      0t0 8337 /dev/hvc0
    sh        808 root    1w   CHR  229,0      0t0 8337 /dev/hvc0
    .ecryptfs 810 root    1w   CHR  229,0      0t0 8337 /dev/hvc0
    sed       833 root    1w   CHR  229,0      0t0 8337 /dev/hvc0
```

Looks to me like a faulty `lsof` since `/dev/hvc0` is definitely not under `/home/alice`.

## Technical details

nixos-unstable-small 49d97c34958c1b31c509fe1cb52d97c998bd6184

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39496
