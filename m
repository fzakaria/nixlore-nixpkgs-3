From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon session permanently locked
Date: Tue, 22 Oct 2019 14:33:48 +0000
Message-ID: <71679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71679
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When i lock the session, i'm not able to login again.

**To Reproduce**
Steps to reproduce the behavior:
1. lock session
2. try to get login screen (move mouse, click mouse, hit keys on keyboard)
3. the screen stays black
4. switch to tty1 (STRG + ALT + F1) and back to tty7 (STRG + ALT + F7)
5. then a screen appears that says that the session is locked

![IMG_20191022_144317](https://user-images.githubusercontent.com/91113/67295978-2319e380-f4e8-11e9-9db2-b4a9d2ec3734.jpg)

it stays forever

when go to tty1, login, open syslog, go back to tty7, wait 10 seconds and see the log, i see this messages always

![IMG_20191022_143846](https://user-images.githubusercontent.com/91113/67296110-4e043780-f4e8-11e9-8ad4-4d401e524b32.jpg)

```
Oct 22 14:33:14 ethmoid kernel: rfkill: input handler disabled
Oct 22 14:33:16 ethmoid kernel: [drm] PCIE gen 3 link speeds already enabled
Oct 22 14:33:16 ethmoid kernel: [drm] PCIE GART of 2048M enabled (table at 0x0000000000040000).
Oct 22 14:33:16 ethmoid kernel: radeon 0000:02:00.0: WB enabled
Oct 22 14:33:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 0 use gpu addr 0x0000000080000c00 and cpu addr 0x0000000028d10501
Oct 22 14:33:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 1 use gpu addr 0x0000000080000c04 and cpu addr 0x0000000081bb9a20
Oct 22 14:33:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 2 use gpu addr 0x0000000080000c08 and cpu addr 0x0000000059366c5c
Oct 22 14:33:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 3 use gpu addr 0x0000000080000c0c and cpu addr 0x0000000002a2644c
Oct 22 14:33:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 4 use gpu addr 0x0000000080000c10 and cpu addr 0x000000009b9c6e08
Oct 22 14:33:16 ethmoid kernel: [drm] ring test on 0 succeeded in 1 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ring test on 1 succeeded in 1 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ring test on 2 succeeded in 1 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ring test on 3 succeeded in 4 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ring test on 4 succeeded in 4 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ib test on ring 0 succeeded in 0 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ib test on ring 1 succeeded in 0 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ib test on ring 2 succeeded in 0 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ib test on ring 3 succeeded in 0 usecs
Oct 22 14:33:16 ethmoid kernel: [drm] ib test on ring 4 succeeded in 0 usecs
Oct 22 14:33:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:33:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:33:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:33:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:33:26 ethmoid lxd[905]: t=2019-10-22T14:33:26+0200 lvl=warn msg="Failed connecting to global database (attempt 6985): failed to create dqlite connection: no available dqlite leader server found"
Oct 22 14:34:15 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:15 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:15 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:16 ethmoid .gala-wrapped[1343]: g_array_unref: assertion 'array' failed
Oct 22 14:34:16 ethmoid kernel: [drm] PCIE gen 3 link speeds already enabled
Oct 22 14:34:16 ethmoid kernel: [drm] PCIE GART of 2048M enabled (table at 0x0000000000040000).
Oct 22 14:34:16 ethmoid kernel: radeon 0000:02:00.0: WB enabled
Oct 22 14:34:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 0 use gpu addr 0x0000000080000c00 and cpu addr 0x0000000028d10501
Oct 22 14:34:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 1 use gpu addr 0x0000000080000c04 and cpu addr 0x0000000081bb9a20
Oct 22 14:34:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 2 use gpu addr 0x0000000080000c08 and cpu addr 0x0000000059366c5c
Oct 22 14:34:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 3 use gpu addr 0x0000000080000c0c and cpu addr 0x0000000002a2644c
Oct 22 14:34:16 ethmoid kernel: radeon 0000:02:00.0: fence driver on ring 4 use gpu addr 0x0000000080000c10 and cpu addr 0x000000009b9c6e08
Oct 22 14:34:16 ethmoid kernel: [drm] ring test on 0 succeeded in 1 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ring test on 1 succeeded in 1 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ring test on 2 succeeded in 1 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ring test on 3 succeeded in 4 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ring test on 4 succeeded in 4 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ib test on ring 0 succeeded in 0 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ib test on ring 1 succeeded in 0 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ib test on ring 2 succeeded in 0 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ib test on ring 3 succeeded in 0 usecs
Oct 22 14:34:16 ethmoid kernel: [drm] ib test on ring 4 succeeded in 0 usecs
Oct 22 14:34:16 ethmoid kernel: rfkill: input handler enabled
Oct 22 14:34:28 ethmoid lxd[905]: t=2019-10-22T14:34:28+0200 lvl=warn msg="Failed connecting to global database (attempt 6990): failed to create dqlite connection: no available dqlite leader server found"
Oct 22 14:34:31 ethmoid kernel: rfkill: input handler disabled
```

**Expected behavior**

I'm able to login.

**Additional context**

The lock screen appeared before, but always go away after some seconds. This time it stays forever.

This problem appears since upgrade to NixOS 19.09.

The hardware is a Thinkpad L470 with integrated intel graphics and dedicted radeon.

**Wordaround**

I killed the pantheon session process and got the login screen again.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b, nixos-hardware, nixos-unstable-20.03pre196836.1c40ee6fc44"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: pantheon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71679
