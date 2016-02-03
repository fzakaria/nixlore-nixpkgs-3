From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot boot latest NixOS unstable
Date: Wed, 03 Feb 2016 17:58:35 +0000
Message-ID: <12806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12806
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 77f8f35 nixos unstable, on virtualbox with gnome, black screen. The journal isn't very helpful because it doesn't even say that it's trying to start X, maybe it didn't flush to disk:

```
Feb 03 17:26:32 nixos systemd[1]: Starting udev Kernel Device Manager...
Feb 03 17:26:32 nixos systemd-journald[356]: Journal started
Feb 03 17:26:32 nixos systemd[1]: Started Journal Service.
Feb 03 17:26:31 nixos systemd-modules-load[357]: Inserted module 'cpufreq_ondemand'
Feb 03 17:26:31 nixos systemd-modules-load[357]: Inserted module 'loop'
Feb 03 17:26:32 nixos systemd[1]: Starting Flush Journal to Persistent Storage...
Feb 03 17:26:32 nixos systemd[1]: Started udev Kernel Device Manager.
Feb 03 17:26:32 nixos kernel: ACPI: AC Adapter [AC] (on-line)
Feb 03 17:26:32 nixos systemd-modules-load[357]: Inserted module 'ppp_mppe'
Feb 03 17:26:32 nixos kernel: PPP MPPE Compression module registered
Feb 03 17:26:32 nixos kernel: piix4_smbus 0000:00:07.0: SMBus base address uninitialized - upgrade BIOS or use force_addr=0xaddr
Feb 03 17:26:33 nixos kernel: input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input4
Feb 03 17:26:33 nixos kernel: ACPI: Power Button [PWRF]
Feb 03 17:26:33 nixos kernel: input: Sleep Button as /devices/LNXSYSTM:00/LNXSLPBN:00/input/input5
Feb 03 17:26:33 nixos kernel: ACPI: Sleep Button [SLPF]
Feb 03 17:26:33 nixos kernel: Linux agpgart interface v0.103
Feb 03 17:26:33 nixos kernel: e1000: Intel(R) PRO/1000 Network Driver - version 7.3.21-k8-NAPI
Feb 03 17:26:33 nixos kernel: e1000: Copyright (c) 1999-2006 Intel Corporation.
-- Reboot --
```

That's it. Anybody experiencing this problem? I rebooted after 8 minutes, about 17:34.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12806
