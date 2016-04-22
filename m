From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rtl8723bs: improved build and split off firmware
Date: Fri, 22 Apr 2016 14:59:17 +0000
Message-ID: <14896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14896
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NextThingCo CHIP (armv7l) and Intel ComputeStick (x86_64).

I split the firmware into its own package because, as I understand it, binary firmware can not be GPLed, as the rest of the code is.

I added this firmware to the list enabled by "all" in nixos; I don't know if that's appropriate.

To enable in configuration.nix for testing:

```
hardware.firmware = [ pkgs.rtl8723bs-firmware ];
boot.extraModulePackages = [ config.boot.kernelPackages.rtl8723bs ];
```

I believe this is how it should be done; please correct me if I'm wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14896
base-commit: 3db3355c835622123245515cdba65edb274e9e7b
