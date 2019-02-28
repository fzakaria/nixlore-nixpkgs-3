From: "deej-io" <deej-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Live media on Dell XPS 15 9570. 18.09 and 19.09pre won't boot. 17.09 boots but cannot start display manager.
Date: Thu, 28 Feb 2019 11:03:13 +0000
Message-ID: <56514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56514
X-GitHub-Login: deej-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've been excited to try out NixOS but I seem to have gotten stuck almost immediately.

NixOS 18.09 and 19.09pre won't boot at all. When I select the USB UEFI partition in my BIOS I am greeted a black screen with a static cursor in the top left corner. I cannot even seem to get to a boot loader.

I am getting the above issues with the following versions:

- 18.09 Graphical
- 18.09 Minimal x64
- 19.09pre Graphical

I have tried with two different USB sticks and have tried booting Arch again with the same sticks which boot successfully.

I then tried to use the 17.09 Graphical version which would boot into the successfully into the tty. When trying to start the display-manager with `systemctl start display-manager`, I would get the same black screen with static cursor in the top left. It would flick between this and the tty 3 times before returning the tty. `systemctl status display-manager` would suggest the the xserver failed to start, but there's so much info there that I cannot pinpoint what exactly is causing it.

I also tried the `nomodeset` boot option, which also failed to start display-manager in the same manner.

I am going to try some of the other kernel parameters on this version, but I am unsure how to do the same for versions 18+ as I cannot even get into the bootloader.

### Steps to reproduce

Attempt to boot the NixOS live media on a Dell XPS 15 9570 laptop.

(Sorry for the lack of specifics here...)

## Technical details

I used `dd` to create the live media. I have also tried `cp`ing to the device directly. I have also tried using Rufus on a Windows installation. All exhibit the same issues.

I am trying to do this on a Dell XPS 15 9570 which has the following hardware:

CPU: Intel Core i7-8750H @ 12x 4.1GHz [49.0°C]
GPU: GeForce GTX 1050 Ti with Max-Q Design (Optimus)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56514
