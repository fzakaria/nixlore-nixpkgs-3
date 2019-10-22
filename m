From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removing LVM snapshot hangs in semop() syscall
Date: Tue, 22 Oct 2019 18:04:45 +0000
Message-ID: <71701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71701
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Creating a LVM snapshot and then removing it again used to work fine in NixOS (19.03), but it is buggy in master and NixOS 19.09: `lvremove` hangs forever in semop() syscall.

Workaround: killing `lvremove` when it hangs and running it again completes the removal of the snapshot.

**To Reproduce**
As root (or with sudo).

Setup:

```
pvcreate /dev/vdb1
vgcreate vg0 /dev/vdb1
lvcreate --size 64M --name lvol0 vg0
lvcreate -s -n snap-lvol0 --size=32M /dev/vg0/lvol0
lvs
```

Test:
```
# bug: this hangs on semop() syscall.
timeout 20s strace -t -e semop lvremove --yes /dev/vg0/snap-lvol0",
```

A NixOS test is attached at the end of this post.

**Expected behavior**
`lvremove` should continue to work after upgrading NixOS 19.03 -> 19.09. It should not hang.

**Additional context**
I bisected the bug to commit 0107ee8c322e57cdb2ebcc1c9c4286ff7db53d5c ("Staging next with systemd 243").

When the bug is triggered, I see this console output (from the NixOS test):

```
one: must succeed: timeout 20s strace -t -e semop lvremove --yes /dev/vg0/snap-lvol0
one# 17:39:47 semop(131072, [{0, 1, 0}], 1)  = 0
one# 17:39:47 semop(131072, [{0, 1, 0}], 1)  = 0
one# 17:39:47 semop(131072, [{0, 1, 0}], 1)  = 0
one# 17:39:47 semop(131072, [{0, 1, 0}], 1)  = 0
one# 17:39:47 semop(131072, [{0, 1, 0}], 1)  = 0
one# 17:39:47 semop(131072, [{0, 1, 0}], 1)  = 0
one# 17:39:47 semop(131072, [{0, -1, IPC_NOWAIT}], 1) = 0
one# 17:39:47 semop(131072, [{0, 0, 0}], 1[   10.746634] systemd-udevd[476]: dm-1: Failed to process device, ignoring: No such file or directory
one# [   10.749755] systemd-udevd[486]: dm-2: Failed to process device, ignoring: No such file or directory
one# [   27.829685] nscd[704]: 704 checking for monitored file `/etc/netgroup': No such file or directory
one# )  = -1 EINTR (Interrupted system call)
one# strace: Process 760 detached
```

In successful runs there is no output from "systemd-udevd", but in buggy ones like above, you see these errors about failing to process device mapper file(s).

**NixOS test**
```
# A test to demonstrate lvremove blocking forever on semop() system call, a
# regression introduced between NixOS 19.03 and 19.09, specifically
# https://github.com/NixOS/nixpkgs/commit/0107ee8c322e57cdb2ebcc1c9c4286ff7db53d5c

{ pkgs }:

import (pkgs.path + "/nixos/tests/make-test.nix") ({ pkgs, ...} : rec {
  name = "lvremove-hangs-on-semop";

  nodes = {
    one =
      { config, ... }:
      {
        boot.initrd.kernelModules = [ "dm-snapshot" ];

        environment.systemPackages = with pkgs; [
          parted
        ];

        # sizes of additional disk images to attach to the VM
        virtualisation.emptyDiskImages = [ 128 ];
      };
  };

  testScript = ''
    startAll;
    $one->waitForUnit("default.target");

    $one->succeed('lsblk -f >&2');
    $one->succeed(
      "parted --script /dev/vdb mklabel gpt"
      . " mkpart primary 1M 100%",
      "udevadm settle",
      "pvcreate /dev/vdb1",
      "vgcreate vg0 /dev/vdb1",
      "lvcreate --size 64M --name lvol0 vg0",
      "lvcreate -s -n snap-lvol0 --size=32M /dev/vg0/lvol0",
      "lvs",
      # bug: hangs on semop() syscall. Killing the process and running once
      # more allows it to continue.
      "timeout 20s strace -t -e semop lvremove --yes /dev/vg0/snap-lvol0",
    );
  '';
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71701
