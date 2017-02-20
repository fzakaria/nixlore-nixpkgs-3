From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 16:51:38 +0000
Message-ID: <23020.c281129596@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-281129596
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, with one caveat - quite often some of the reboots done by the test take a quite a bit of time, e.g:

````
machine# [    0.000000] Zone ranges:
machine# [    0.000000]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine# [    0.000000]   DMA32    [mem 0x0000000001000000-0x000000002ffddfff]
machine# [    0.000000]   Normal   empty
machine# [    0.000000] Movable zone start for each n
machine# [    0.000000] tsc: Detected 2593.994 MHz processor
machine# [   76.867607] Calibrating delay loop (skipped) preset value.. 5187.98 BogoMIPS (lpj=2593994)
machine# [   76.868478] pid_max: default: 32768 minimum: 301
machine# [   76.868987] ACPI: Core revision 20160831
machine# [   76.870146] ACPI: 1 ACPI AML tables successfully acquired and loaded
machine# [   76.870830] Security Framework initialized
````

That doesn't ever seem to happen on the first boot, only on subsequent boots of the same VM. IIRC I can see those in the hydra logs as well.

Re: the random failures: I have observed that to happen when nested virtualization is used.
