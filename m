From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libusb broken?
Date: Tue, 09 May 2017 12:35:41 +0000
Message-ID: <25642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25642
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to run any of `xsane`, `simple-scan` gives me:
```
$ simple-scan
/home/danbst/.nix-profile/bin/simple-scan: error while loading shared libraries: /nix/store/chpxpl713q2ibdip4k9pkvlrzyvhpwva-libusb-1.0.20/lib/libusb-1.0.so.0: invalid ELF header
```
Seems like the mentioned file is broken:
```
$ hexdump -C /nix/store/chpxpl713q2ibdip4k9pkvlrzyvhpwva-libusb-1.0.20/lib/libusb-1.0.so.0.1.0
00000000  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
0001d840  00 00 00 00 00 00 00 00                           |........|
0001d848
```

### Steps to reproduce
Try to run `xsane` or `simple-scan`


## Technical details

* System: 17.09.pre.7f3b857 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre106916.c5badb123a
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25642
