From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidiaOptimus.disable no longer works
Date: Mon, 04 Sep 2017 11:44:19 +0000
Message-ID: <28333.c326942166@nixpkgs.nixlore.dev>
In-Reply-To: <28333@nixpkgs.nixlore.dev>
References: <28333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28333#issuecomment-326942166
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem fixed in 17.09 (1b8c7786ee75b), on Linux 4.12.10.

After the manual modprobe the logs are similar to the OP:

```
kernel: bbswitch: version 0.8
kernel: bbswitch: Found integrated VGA device 0000:00:02.0: \_SB_.PCI0.GFX0
kernel: bbswitch: Found discrete VGA device 0000:01:00.0: \_SB_.PCI0.PEG0.PEGP
kernel: ACPI Warning: \_SB.PCI0.PEG0.PEGP._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20170303/nsarguments-95)
kernel: bbswitch: detected an Optimus _DSM function
kernel: pci 0000:01:00.0: enabling device (0006 -> 0007)
kernel: bbswitch: Succesfully loaded. Discrete card 0000:01:00.0 is on
```

but nothing like that can be found in the logs when booting with `hardware.nvidiaOptimus.disable = true;`. Instead my laptop freezes and requires a forced reboot.

Atfer rebooting the logs show nothing mentioning either bbswitch or nvidia, not even something like `bbswitch: version 0.8` from the OP. Considering the last two lines of that log are

```
systemd[1]: Starting Flush Journal to Persistent Storage...
systemd-journald[652]: Time spent on flushing to /var is 43.291ms for 781 entries.
```

could it be that any additional information is not synced to disk even though it's actually logged?
