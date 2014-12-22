From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing bluetooth firmware
Date: Mon, 22 Dec 2014 00:07:18 +0000
Message-ID: <5427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5427
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bluetooth doesn't work on my Thinkpad T440s:

```
Dez 20 01:36:08 moon kernel: bluetooth hci0: Direct firmware load for intel/ibt-hw-37.7.10-fw-1.80.2.3.d.bseq failed with error -2
Dez 20 01:36:08 moon kernel: bluetooth hci0: Falling back to user helper
```

The needed firmware is part of the `firmware-linux` repository:
http://git.kernel.org/cgit/linux/kernel/git/firmware/linux-firmware.git/tree/intel

In NixOS we're using Debians *.deb packages to get all `firmware-linux` files. The only exception is `firmware-iwlwifi`. In case of iwlwifi we're downloading different packages directly from the iwlwifi project page. Unfortunately, these package doesn't include the bluetooth files (but debians `firmware-iwlwifi` package does)

Is there a reason to separate `firmware-linux-nonfree` and `iwlwifi`? I find it easier to drop our iwlwifi derivation and use debians `firmware-iwlwifi` package in our `firmware-linux-nonfree` derivation. Do I miss something?

@wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5427
