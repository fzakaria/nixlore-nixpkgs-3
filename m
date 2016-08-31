From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Stage 1 boot broken for build-vm
Date: Wed, 31 Aug 2016 13:13:28 +0000
Message-ID: <18159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18159
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild build-vm` on latest master (21282246208b7591d1431beef7fc6c8e7affef0d) yields this:

![qemu i7pc _001](https://cloud.githubusercontent.com/assets/133602/18129770/8788e0c6-6f8c-11e6-90e5-916784a7f18e.png)

Basically, the boot hangs with the message `/init: line 95: can't open '/dev/null'`. I guess I could be brave and try this on a real system (possibly it only affects the VM), but I figured it post this issue anyway :-)

It works like it should just a few days ago: 898edb0fbc3f23b24b7e28bad0cdd3e57ad5dcc7.
## Steps to reproduce
- Enter latest nixpkgs.git working tree (i.e. 21282246208b7591d1431beef7fc6c8e7affef0d)
- `nixos-rebuild -I nixpkgs=. build-vm`
- `./result/bin/run-*-vm -m 4096`
## Technical details
- System: NixOS 16.09pre 64-bit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18159
