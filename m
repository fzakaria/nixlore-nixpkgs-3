From: "darthdeus" <darthdeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My `/nix/var/nix/gcroots/profiles` symlinks to `/mnt/nixos/nix/var/nix/profiles` instead of just `/nix/var/nix/profiles`
Date: Wed, 20 Nov 2019 11:23:17 +0000
Message-ID: <73812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73812
X-GitHub-Login: darthdeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit** by @nh2: Also read duplicate

* https://github.com/NixOS/nixpkgs/issues/83207

because it contains useful extra info in description and comments; I'm closing that one and keeping this one so that we can have discussion in a single ticket for this problem.

Copying some key info from there:

* Caused by NixOS installer
* Symlink seems redundant as recently an (undocumented) feature has been added to nix that makes `/nix/var/nix/profiles` a direct gcroot even without symlink. I have a feeling this bug has been introduced with this change
  * https://github.com/NixOS/nix/issues/3060
* despite the dangling symlink garbage collection works correctly ([quote](https://github.com/NixOS/nixpkgs/issues/83207#issuecomment-633058829))
  * [profiles are handled explicitly in the code](https://github.com/NixOS/nix/blob/master/src/libstore/gc.cc#L320)
    I think that symlink should simply be removed, not repointed.

Workaround to fix the broken link (currently unnecessary due to the above-mentioned issue that it's a GC-root anyway):

```sh
sudo ln -sf /nix/var/nix/profiles /nix/var/nix/gcroots/profiles
```

---

Original content:

**Describe the bug**

Following the pills, I ended up discovering the following

```
$ ls -l /nix/var/nix/gcroots/
total 16
drwxr-xr-x 2 root root 12288 Nov 20 12:05 auto
lrwxrwxrwx 1 root root    18 Nov 17 15:41 booted-system -> /run/booted-system
lrwxrwxrwx 1 root root    19 Nov 19 00:06 current-system -> /run/current-system
drwxr-xr-x 4 root root  4096 Nov 16 23:56 per-user
lrwxrwxrwx 1 root root    31 Nov 16 23:40 profiles -> /mnt/nixos/nix/var/nix/profiles
```

which clearly looks like a bug, because `/mnt/nixos` doesn't even exist, it only did on the system I installed from. I never even created `/mnt/nixos` nor mounted anything there from within NixOS.

**To Reproduce**
Steps to reproduce the behavior:
1. install nixos
2. inspect `ls -l /nix/var/nix/gcroots/profiles`
3. observe incorrect symlink

**Expected behavior**

The symlink should point to `/nix/var/nix/profiles` instead.

**Additional context**

I was installing form Arch Linux using a user install of Nix (I think). I've only used this installation for a few days and haven't fiddled with any of the internals, so I don't think I personally broke it.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 20.03pre201791.c1966522d7d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre201791.c1966522d7d"`
 - channels(darth): `"nixos-20.03pre201791.c1966522d7d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73812
