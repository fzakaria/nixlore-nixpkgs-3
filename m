From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/ethertypes missing
Date: Sun, 24 Mar 2019 10:04:07 +0000
Message-ID: <58200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58200
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My libvirt setup invokes ebtables in the context of the clean-traffic filter and fails because /etc/ethertypes is expected by the ebtables binary.

### Steps to reproduce
Run
```
$ ebtables -A foobar -p ipv4 -j RETURN
Problem with the specified Ethernet protocol 'ipv4', perhaps /etc/ethertypes is missing.
$ strace -etrace=file !! 2>&1 | tail -5
strace -etrace=file ebtables -A foobar -p ipv4 -j RETURN 2>&1 | tail -5
openat(AT_FDCWD, "/nix/store/ndqs999n0zxyc3aivxg0kl73hpmzkvmn-iptables-1.8.2/lib/xtables/libxt_standard.so", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/etc/ethertypes", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/ethertypes", O_RDONLY) = -1 ENOENT (No such file or directory)
Problem with the specified Ethernet protocol 'ipv4', perhaps /etc/ethertypes is missing.
+++ exited with 255 +++
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.2, NixOS, 19.03.git.ef5adfa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58200
