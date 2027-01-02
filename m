From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Sat, 02 Jan 2027 04:10:25 +0000
Message-ID: <608412.c8298520516@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8298520516
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on a ThinkPad P16s Gen 2 AMD (QCNFA765, subsystem 17aa:9309, WCN6855 hw2.1) with kernel 6.18.69 (xanmod) on NixOS 26.11.

As a lighter alternative to pinning the whole `linux-firmware` to 20261124, prepending a package with only the old `amss.bin` to `hardware.firmware` works for me. It keeps every other firmware at 20261224 and avoids rebuilding and recompressing the whole firmware set.

```nix
{ lib, pkgs, ... }:
let
  amss = pkgs.fetchurl {
    url = "https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261124/ath11k/WCN6855/hw2.0/amss.bin";
    hash = "sha256-4Ssj3cS40tKhCmUaXW/c0A9g/K6ITSz12tF2JyEfzf0=";
  };
in
{
  hardware.firmware = lib.mkBefore [
    (pkgs.runCommand "wcn6855-hw2.1-amss-3.6510.41" { } ''
      install -Dm444 ${amss} $out/lib/firmware/ath11k/WCN6855/hw2.1/amss.bin
    '')
  ];
}
```

The file has to go to `hw2.1` directly. In `linux-firmware`, `hw2.1/amss.bin` is a symlink to `hw2.0` inside that package, so overriding only `hw2.0` does not affect what the kernel loads for hw2.1 chips. If your chip is hw2.0 (check `ath11k_pci ...: wcn6855 hw2.x` in dmesg), install it to `hw2.0` instead.

After applying it and fully powering off (a plain reboot is not enough), the kernel loads `WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41` and Wi-Fi works again.
