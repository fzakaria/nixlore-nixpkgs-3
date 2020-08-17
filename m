From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Mon, 17 Aug 2020 08:02:55 +0000
Message-ID: <84105.c674727693@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-674727693
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Sorry for the silence - didn't get to this until now.

I slightly [updated your configuration](https://gist.github.com/flokli/734a1224e931af4b52561c436ca09ce1), and used the [build-qcow2.nix](https://gist.github.com/tarnacious/f9674436fff0efeb4bb6585c79a3b9ff) to build a `nixos.qcow2` image:
```
nix-build '<nixpkgs/nixos>' -A config.system.build.qcow2 --arg configuration "{ imports = [ ./build-qcow2.nix ]; }" -I nixpkgs=/path/to/my/nixpkgs
```
I copied `nixos.qcow2` from the resulting store path, and used "Import existing disk image" from `virt-manager`. I selected "Generic default" as Operating system, and manually increased memory and cpu, but selecting "NixOS Unstable" also seemed to have the same effect.

I could both see and update Grub counting down at View -> Text Consoles -> {Serial 1, Graphical Console Spice}.

 - Without `console=tty0` (as in your example) at the beginning of `boot.kernelParams`, I saw all Linux' boot output (including that from stage1/2, which would ask for the luks passphrase) at the serial console.
 - If I added `console=tty0` at the front, that output appeared on the graphical console instead.

In both cases, getty did start up on both consoles after boot was finished, and I didn't experience different behaviour across reboots as described in https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-654844464.

stage1/2 seems to only be able to ask for a password on one console.

If I removed `console=ttyS0…` from `boot.kernelParams`, there was no output during linux booting, and no getty was spawned there (which makes sense, given systemd starts gettys on all the ttys, and parses the kernel cmdline for additional consoles).

TLDR:
 - Grub can be used simultaneously from serial(s) and graphical consoles, using the `boot.loader.grub.extraConfig` from above
 - systemd will spin up gettys (and spin them up again if you exit your session) for all virtual terminals and consoles passed via `boot.kernelParams` (see http://0pointer.de/blog/projects/serial-console.html for details)
 - stage1/2 can only ask for a password on one console, it'll pick the first one from `boot.kernelParams`.

@devhell can you reproduce this?
