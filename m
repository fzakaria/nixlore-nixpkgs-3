From: "marler8997" <marler8997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox display fails when `VMSVGA` Graphics Controller
Date: Thu, 21 Mar 2019 19:37:50 +0000
Message-ID: <58070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58070
X-GitHub-Login: marler8997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing NixOS on virtualbox with the minimal install CD.  If I chose the default boot option, graphics would stop working around "NixOS Stage 1.  Changing it to the (nomodeset), graphics started working.

After installing NixOS and rebooting, graphics stopped working again at some point during systemd boot.

I messed around with the graphics settings, changing the Graphics Controller from `VMSVGA` to `VBoxSVGA` fixed both issues.  I was able to boot with the CD with the default GRUB boot option and I was able to boot using NixOS that was installed to the drive.

### Steps to reproduce

* Setup a VirtualBox Machine.
  * I used 4096 MB or RAM.
  * I set the CPU count to 4.
  * You can double check that the problematic `VMSVGA` graphics controller is being used
* Download the NixOS minimal install  CD, add it to the VirtualBox machine
* Start the machine
* Let it boot with the default boot option
* Graphics will stop working around NixOS Stage 1

You can workaround the issue in this case by selecting the `(nomodeset)` option.  Otherwise, you can change the Graphics Controller to `VBoxSVGA` and that should also fix it.

### Notes

My guess is that the default linux kernel doesn't support the VMSVGA graphics controller.  The fix is probably just an extra config option in NixOS's default kernel config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58070
