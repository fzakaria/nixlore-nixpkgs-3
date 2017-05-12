From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos] Stage 1 error : could not insert 'crc32c_intel': No such device
Date: Fri, 12 May 2017 12:20:00 +0000
Message-ID: <25734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25734
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
* There is error message while booting on stage 1

### Steps to reproduce
* A fresh installed from USB boot

## Technical details
* System: NixOS: `17.09pre107265.0afb6d789c (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `"17.09pre107265.0afb6d789c"`
* Sandboxing enabled: `build-use-sandbox = false`

## Additional info
* CPU is `AMD Athlon(tm) II X2 270` (also same problem occurred on another laptop with `Intel Atom N450`)

    $ dmesg | grep -i crc32c
    [    0.610578] Btrfs loaded, crc32c=crc32c-generic
    [    0.611970] stage-1-init: loading module crc32c...
    [    0.623988] stage-1-init: modprobe: ERROR: could not insert 'crc32c_intel': No such device

    $ lsmod | grep -i crc32
    crc32c_generic         16384  1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25734
