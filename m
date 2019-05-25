From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot respond to prompt in stage1
Date: Sat, 25 May 2019 12:14:41 +0000
Message-ID: <62049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62049
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a VM on Vultr, and when I get to [the `fail` function](https://github.com/NixOS/nixpkgs/blob/cc97412a2663fd8ee606098f20a37c1b7a817454/nixos/modules/system/boot/stage-1-init.sh#L47) of stage1, I cannot use the keyboard on the remove console to select an item.

Oddly though, Grub works.

### Steps to reproduce

* Run Nixos on Vultr
* edit the boot command from grub with 'e'
* add `boot.debug1` to the linux command line, boot with ctrl-x
* You'll see the menu for `fail`, but no response to keyboard input

It seems as if the keyboard input is intercepted somewhere.

It would be great if `boot.debug1` would directly start a shell instead of prompting. Perhaps that won't make a difference though if input doesn't work…

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62049
