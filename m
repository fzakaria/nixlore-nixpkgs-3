From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable blocked on broken boot tests
Date: Mon, 22 Jul 2019 09:57:46 +0000
Message-ID: <65256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65256
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Eg. nixos:trunk-combined:nixos.tests.boot.uefiUsb.x86_64-linux:

```
running the VM test script
machine: starting vm
machine# sh: syntax error: unexpected "("
building of '/nix/store/kmh86jrg61cmjzl9hif98zm1n546xldj-vm-test-run-boot-uefi-usb' timed out after 7200 seconds of silence
```


**To Reproduce**

`nix-build nixos/release.nix --arg supportedSystems '["x86_64-linux"]' -A tests.boot.uefiUsb`

**Additional context**

The cause appears to be #64815, as reverting b392c5ab4decc1a74e83b8614ff9ea9da9fee8be fixes the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65256
