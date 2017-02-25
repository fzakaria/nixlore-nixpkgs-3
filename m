From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686 swap problems in tests (master)
Date: Sat, 25 Feb 2017 13:12:51 +0000
Message-ID: <23107.c282483206@nixpkgs.nixlore.dev>
In-Reply-To: <23107@nixpkgs.nixlore.dev>
References: <23107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23107#issuecomment-282483206
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More testing; I think I see three distinctive patterns:

1. Test succeeds;
2. Test fails infinitely waiting for machine to respond to network request after resume.
3. (rare) [Internal KVM error](https://github.com/NixOS/nixpkgs/issues/23107#issuecomment-282059070)

This shows up in log in situation 2:
```
machine# [    1.529586] PM: Image loading progress: 100%
machine# [    1.530081] PM: Image loading done.
machine# [    1.530342] PM: Read 89340 kbytes in 0.22 seconds (406.09 MB/s)
machine# [    1.531371] Suspending console(s) (use no_console_suspend to debug)
vde_switch: EOF data port: Interrupted system call
```
i.e. something happens with `vde_switch` or `qemu`, maybe machine suddenly halts -- not sure...

Either way, this is not because the machine hangs, netcat doesn't start or something like this -- on successes we see more logs from the machine, like:

```
machine# [    1.537849] Suspending console(s) (use no_console_suspend to debug)
machine# [    5.336002] PM: freeze of devices complete after 21.770 msecs
machine# [    5.336133] PM: late freeze of devices complete after 0.127 msecs
machine# [    5.338409] PM: noirq freeze of devices complete after 2.272 msecs
machine# [    5.338411] ACPI: Preparing to enter system sleep state S4
machine# [    5.338435] PM: Saving platform NVS memory
machine# [    5.338435] Disabling non-boot CPUs ...
machine# [    5.338671] PM: Creating hibernation image:
machine# [    5.342469] PM: Need to copy 22304 pages
machine# [    1.587801] kvm-clock: cpu 0, msr 0:17fd9001, primary cpu clock, resume
machine# [    1.587824] PM: Restoring platform NVS memory
machine# [    1.588518] Suspended for 3.543 seconds
machine# [    1.588597] ACPI: Waking up from system sleep state S4
machine# [    1.590730] PM: noirq restore of devices complete after 2.101 msecs
machine# [    1.590853] PM: early restore of devices complete after 0.060 msecs
machine# [    1.593212] rtc_cmos 00:00: System wakeup disabled by ACPI
machine# [    1.594761] usb usb1: root hub lost power or was reset
machine# [    1.783424] ata2.00: configured for MWDMA2
machine# [    1.950600] usb 1-1: reset full-speed USB device number 2 using uhci_hcd
machine# [    2.091663] PM: restore of devices complete after 498.495 msecs
machine# [    2.099568] Restarting tasks ...
```
