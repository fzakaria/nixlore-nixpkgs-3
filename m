From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos test driver doesn't work with multiple emptyDiskImages
Date: Sun, 17 Nov 2019 13:48:25 +0000
Message-ID: <73559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73559
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe a NixOS VM test that uses `emptyDiskImages` on more than one VM, and run it via `nixosTests.testName`.

Observe it works with the perl test driver, but fails with the python test driver.

The python test code shows something like this:
```
qemu-system-x86_64: -drive file=/build /empty0.qcow2,id=drive2,if=none,index=2,werror=report: Failed to get "write" lock
```

This seems to be caused due to some differences in passing around environment to the `startVM` script created in `qemu-vm.nix`, which causes it to not create the `empty$idx.qcow2` images in a per-vm tmpdir, but all in the same location (and by that, trying to use `empty0.qcow2` from two different VMs at once.

cc @tfc @Mic92 @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73559
