From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel panic during boot in 19.09
Date: Wed, 13 Nov 2019 17:01:30 +0000
Message-ID: <73355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73355
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When upgrading from 19.03 to 19.09 I can't boot anymore as the kernel crashes (see screenshot). I tried kernels from 4.19.80 to 4.19.84, same problem. My current generation of 19.03 runs on 4.19.80 without manifesting this problem.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to 19.09
2. Crash
3. ?

**Expected behavior**

I expect kernel not to crash.

**Screenshots**

![photo_2019-11-13_17-55-26](https://user-images.githubusercontent.com/452/68785777-f6687000-063e-11ea-89f4-18fc524f6e78.jpg)

**Additional context**

I am running this on Dell Precision 7520.

[lshw output](https://github.com/NixOS/nixpkgs/files/3842469/lshw.txt)


**Metadata**

From 19.03 that does boot:

```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.03.173632.658eed76bbf (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09.1223.cb2cdab7136"`
 - channels(yrashk): `"nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73355
