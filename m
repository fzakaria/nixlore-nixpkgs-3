From: "marler8997" <marler8997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphics not working during NixOS Install
Date: Mon, 25 Mar 2019 16:00:11 +0000
Message-ID: <58275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58275
X-GitHub-Login: marler8997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed NixOS on bare metal in a computer of mine this last weekend...and graphics did not work.  They just stop updating after a certain point in the boot, however, the OS still boots and you can still type commands.  Even though I couldn't see what was going on, I was able to issue a "poweroff" command from the keyboard and turn of the computer with it.  I had to use the `(nomodeset)` option to boot Nix, and after installing nix, graphics still do not work.

This is the same experience I had on virtualbox (see https://github.com/NixOS/nixpkgs/issues/58070) with the `VMSVGA` graphics controller, however, this time I can't fix it by changing the graphics controller since it's actual hardware.

This means I can't use nix on my ASUS P7H55-M LE Motherboard.

### Steps to reproduce

Unfortunately this requires hardware.  But the steps to reproduce is simply to take a NixOS minimal installation CD and boot with it on hardware.   Graphics won't work but you can still install NixOS using the `(nomodeset)` boot option.  However, even after you install nix, graphics still wont work.

## Notes

The graphics stop working very early in boot.  I believe this is a problem with the kernel config.  I think the solution is to modify Nix's kernel config to support more graphics hardware.  I was able to install Ubuntu on this same machine, which tells me that the linux kernel does support my hardware, it's just that Nix's configuration does not enable it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58275
