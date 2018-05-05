From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 13:59:06 +0000
Message-ID: <40004.c386807545@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386807545
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tty0` should always be the first virtual console regardless of platform... which in the case of QEMU for ARM/AArch64 will point to nothingness, until you plug in a emulated graphics card.

> Kernel messages will be sent to all passed consoles, but only the last one will be the one /dev/console is pointing to (that will be the one normally used for initrd and systemd output).

Right, that was the problem; it's actually impossible to have e.g. the initrd ask for a passphrase and be able to respond to it from either the virtual console or the serial console.

Fortunately, most of the time the user doesn't need to interact with stage-1, just see its output. In fact stage-1 already tries to capture the output so it ends up in journalctl: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L89. Maybe that code could be extended so that it shows up on the other consoles as well. (In fact, I don't understand why that isn't happening with the current code, given it's writing to `/dev/kmsg`).
