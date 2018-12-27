From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: Kernel module `hid_cherry` for Cherry keyboards not detected
Date: Thu, 27 Dec 2018 11:30:56 +0000
Message-ID: <52962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52962
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hid_cherry` should be added `initrdAvailableKernelModules` when a relevant keyboard is detected.
See also https://github.com/NixOS/nixpkgs/pull/47665#discussion_r243097831 from @edolstra.

This can be reproduced, for example, with `Cherry KC 1000 PC`, a rather popular keyboard in Europe.

Some details from sysfs on my system:
```
dev=/sys/devices/pci0000:00/0000:00:07.1/0000:27:00.3/usb3/3-1
cat $dev/3-1:1.1/0003:046A:0023.0002/uevent
  # Output:
  # DRIVER=cherry
  # HID_ID=0003:0000046A:00000023
  # ...
```
Maybe the simplest way to solve this is to add a list of pre-defined modules in `nixos-generate-config` that are enabled when present in the running system.

##### Scope
Affects the `master` branch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52962
