From: "alicerum" <alicerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Primusrun not working correctly
Date: Thu, 25 Dec 2014 09:49:49 +0000
Message-ID: <5465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5465
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know whether it's a bug or just my dumbness. I've installed bumblebee, optirun and optirun32 work fine, games run. Then i installed primus and primusrun doesn't work as expected.

``` bash
[wv@wyvernscave:~]$ primusrun openarena
primus: fatal: broken GLX on main X display
```

Dmesg output:

```
[56291.817295] bbswitch: enabling discrete graphics
[56292.221342] vgaarb: device changed decodes: PCI:0000:01:00.0,olddecodes=none,decodes=none:owns=none
[56292.221574] [drm] Initialized nvidia-drm 0.0.0 20130102 for 0000:01:00.0 on minor 1
[56292.221580] NVRM: loading NVIDIA UNIX x86_64 Kernel Module  340.58  Fri Oct 31 17:40:28 PDT 2014
[56292.253076] nvidia 0000:01:00.0: irq 48 for MSI/MSI-X
[56292.255087] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255129] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255178] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255201] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255222] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255243] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255290] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.255312] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56292.596107] ACPI Warning: \_SB_.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20131218/nsarguments-95)
[56293.101160] [drm] Module unloaded
[56293.103404] bbswitch: disabling discrete graphics
```

Did i forget something like little tiny flag `primusrun.enable =  true;` or anything like that or is it really an issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5465
