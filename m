From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add udev rules for Ledger devices
Date: Thu, 03 May 2018 22:40:04 +0000
Message-ID: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds udev rules for [Ledget wallets](https://www.ledgerwallet.com/), allowing you to use a Ledger device by adding `hardware.ledger.enable = true;` to your NixOS config.

The source file is a bash script at https://github.com/LedgerHQ/udev-rules/blob/master/add_udev_rules.sh and I made the `ledger-udev-rule` package by applying some replacements with `sed`. The rules file ends up looks like this:

**`lib/udev/rules.d/20-ledger.rules`**
```
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="1b7c",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="2b7c",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="3b7c",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="4b7c",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="1807",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="1808",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2c97", ATTRS{idProduct}=="0000",  TAG+="uaccess"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2c97", ATTRS{idProduct}=="0001",  TAG+="uaccess"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39950
base-commit: 301f14e993e54d1fa79b47c2efa699ea2c774b4b
