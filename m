From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Started udev Wait for Complete Device Initialization (NixOS 17.03)
Date: Fri, 10 Mar 2017 22:01:19 +0000
Message-ID: <23729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23729
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since I upgraded to NixOS 17.03beta251.c0ecd31 (Gorilla) on my laptop, I'm getting these ACPI errors on boot:

```
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Needed [Buffer/String/Package], found [Integer] ffff96421e330dc8 (20160831/exresop-594)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Exception: AE_AML_OPERAND_TYPE, While resolving operands for [OpcodeName unavailable] (20160831/dswexec-461)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WVPO] (Node ffff96422089a668), AE_AML_OPERAND_TYPE (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WMPV] (Node ffff96422089a6b8), AE_AML_OPERAND_TYPE (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo audit: NETFILTER_CFG table=filter family=10 entries=24
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Needed [Buffer/String/Package], found [Integer] ffff9642165a7318 (20160831/exresop-594)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Exception: AE_AML_OPERAND_TYPE, While resolving operands for [OpcodeName unavailable] (20160831/dswexec-461)
mars 10 22:44:45 hp-elitebook-theo audit[632]: SYSCALL arch=c000003e syscall=54 success=yes exit=0 a0=4 a1=29 a2=40 a3=eae320 items=0 ppid=503 pid=632 auid=4294967295 uid=0 gid=0 euid=0 suid=
mars 10 22:44:45 hp-elitebook-theo audit: PROCTITLE proctitle=6970367461626C6573002D77002D4100494E505554002D6A006E69786F732D6677
mars 10 22:44:45 hp-elitebook-theo systemd[1]: Started Firewall.
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WVPO] (Node ffff96422089a668), AE_AML_OPERAND_TYPE (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: 
mars 10 22:44:45 hp-elitebook-theo kernel: Method parse/execution failed 
mars 10 22:44:45 hp-elitebook-theo kernel: [\_SB.WMIV.WMPV] (Node ffff96422089a6b8)
mars 10 22:44:45 hp-elitebook-theo kernel: , AE_AML_OPERAND_TYPE
mars 10 22:44:45 hp-elitebook-theo kernel:  (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Needed [Buffer/String/Package], found [Integer] ffff9642165a75a0 (20160831/exresop-594)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Exception: AE_AML_OPERAND_TYPE, While resolving operands for [OpcodeName unavailable] (20160831/dswexec-461)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WVPO] (Node ffff96422089a668), AE_AML_OPERAND_TYPE (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WMPV] (Node ffff96422089a6b8), AE_AML_OPERAND_TYPE (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo kernel: input: HP WMI hotkeys as /devices/virtual/input/input13
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Attempt to CreateField of length zero (20160831/dsopcode-168)
mars 10 22:44:45 hp-elitebook-theo audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=firewall comm="systemd" exe="/nix/store/4mhj2swvnacffi9zyj54gd5ig343jwga-system
mars 10 22:44:45 hp-elitebook-theo systemd[1]: Started Network Time Synchronization.
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WVPI] (Node ffff96422089a618), AE_AML_OPERAND_VALUE (20160831/psparse-543)
mars 10 22:44:45 hp-elitebook-theo kernel: ACPI Error: Method parse/execution failed [\_SB.WMIV.WMPV] (Node ffff96422089a6b8), AE_AML_OPERAND_VALUE (20160831/psparse-543)
```

And then booting lags for a few seconds while showing `Started udev Wait for Complete Device Initialization.` In journalctl here are some lines around this message:

```
mars 10 22:45:00 hp-elitebook-theo kernel: mei_wdt mei::05b79a6f-4628-4d7f-899d-a91514cb32ab:02: Could not register event ret=-22
mars 10 22:45:00 hp-elitebook-theo kernel: mei_wdt: probe of mei::05b79a6f-4628-4d7f-899d-a91514cb32ab:02 failed with error -22
mars 10 22:45:00 hp-elitebook-theo systemd[1]: Started udev Wait for Complete Device Initialization.
```

One can observe a 15 seconds delay between these two points (although it seemed to me that it was a bit shorter in reality). My laptop has a full SSD drive and before the upgrade the whole booting took at most a few seconds.

I don't know if the two problems I'm reporting are linked to each other though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23729
