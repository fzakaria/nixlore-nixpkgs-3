From: "coldzeek" <coldzeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Tue, 29 Dec 2026 07:38:23 +0000
Message-ID: <608412.c8178303045@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8178303045
X-GitHub-Login: coldzeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data point from a **ThinkPad P14s Gen 5 AMD**, the model the 3.6510.45 update was meant to help: 3.6510.45 fails here, and 3.6510.41 works.

- Wi-Fi: QCNFA765 / WCN6855 hw2.1 `[17cb:1103]`, subsystem `[17aa:9309]`
- Machine: 21ME, BIOS R2LET43W (1.24)
- OS: NixOS unstable, kernel 7.4.0

**linux-firmware 20261224 (`amss.bin` 3.6510.45): no Wi-Fi device.** This was the first boot with it, after about 2.5 hours powered off:

```
[   14.902880] ath11k_pci 0000:03:00.0: wcn6855 hw2.1
[   15.306014] mhi mhi1: Requested to power ON
[   15.306374] mhi mhi1: Power on setup success
[   15.384011] mhi mhi1: Wait for device to enter SBL or Mission mode
[   35.520025] ath11k_pci 0000:03:00.0: failed to power up mhi: -110
[   35.520413] ath11k_pci 0000:03:00.0: failed to start mhi: -110
```

**Same kernel and same linux-firmware 20261224, with only `amss.bin` replaced by the one from 20261124: works** after a full power-off:

```
[   47.233056] mhi mhi1: Wait for device to enter SBL or Mission mode
[   47.849046] ath11k_pci 0000:03:00.0: chip_id 0x12 chip_family 0xb board_id 0xff soc_id 0x400c1211
[   47.849512] ath11k_pci 0000:03:00.0: fw_version 0x11088c35 fw_build_timestamp 2024-04-17 08:34 fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41
```

`m3.bin` and `board-2.bin` are identical in both releases, so the difference is `amss.bin` alone. 3.6510.41 also worked on this machine before the update, with kernel 7.3.9.

I tried one boot with each file on 7.4.0. I don't know whether this unit was affected by the firmware selection issue that 3.6510.45 addresses. Happy to test a fixed build.
