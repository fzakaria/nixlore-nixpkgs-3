From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Copperhead kernel has no modules
Date: Fri, 23 Jun 2017 14:23:48 +0000
Message-ID: <26790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26790
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`linux_hardened_copperhead` does not include any modules

```
λ ls -la /nix/store/wjrypkfpr8nf2jfhszd9zw71zypc2z7j-linux-4.11.6-d/lib/modules/4.11.6/kernel
total 0
dr-xr-xr-x 1 root root   0 Dec 31  1969 .
dr-xr-xr-x 1 root root 346 Dec 31  1969 ..
```
The config seems to suggest lots of modules need to be built

```
λ grep "=m" /nix/store/04zhszk9xb4nzr0whqkr2m6lfl8740k1-linux-config-4.11.6-d | wc -l
4497
```

`linux_4_11` looks like this

```
λ ls -la /nix/store/wp789nqmscrxgq8knq4yxj8gv1dc48ss-linux-4.11.6/lib/modules/4.11.6/kernel
total 0
dr-xr-xr-x 1 root root   98 Dec 31  1969 .
dr-xr-xr-x 1 root root  346 Dec 31  1969 ..
dr-xr-xr-x 1 root root    6 Dec 31  1969 arch
dr-xr-xr-x 1 root root   78 Dec 31  1969 block
dr-xr-xr-x 1 root root 2188 Dec 31  1969 crypto
dr-xr-xr-x 1 root root  860 Dec 31  1969 drivers
dr-xr-xr-x 1 root root  624 Dec 31  1969 fs
dr-xr-xr-x 1 root root  442 Dec 31  1969 lib
dr-xr-xr-x 1 root root   52 Dec 31  1969 mm
dr-xr-xr-x 1 root root  608 Dec 31  1969 net
dr-xr-xr-x 1 root root    8 Dec 31  1969 security
dr-xr-xr-x 1 root root  166 Dec 31  1969 sound
dr-xr-xr-x 1 root root    6 Dec 31  1969 virt
```

Because of the missing modules, the kernel fails to boot.

### Steps to reproduce
- Install Copperhead kernel
- Reboot


/cc @fpletz 

I don't see anything wrong with `modDirVersion` or the derivation itself.
Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26790
