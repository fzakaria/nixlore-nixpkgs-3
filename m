From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Wed, 18 Jan 2017 16:44:28 +0000
Message-ID: <21943.c273529650@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273529650
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra fully agree that duplicating `nixos-install` logic is shitty, and wasn't planning on leaving the duplication in place for long. My original plan was to factor the code a bit differently to split up things that are universal and things that will only work if "you own the machine". I've already started sketching that out locally but it's not ready yet. The idea would then be to have `nixos-install` call out to this shared "filesystem setup" script, and then so would the image builder machinery. The filesystem setup script would have a clear contract that it can't assume anything about the surrounding system and must only change things inside the directory/mount point it's been assigned. Does that sound reasonable? I could also add more branching into `nixos-install` itself, to support being called from an image builder vs. on a native system, but that feels a bit more error-prone and tougher to test, so I'd rather factor it into logical self-contained blocks of functionality.

As you say, the bootloader will probably be more of a pain, as will the activation script. I need to look into whether grub-install can be put directly into an image file, but if not, I might split up the logic a bit and e.g., not pass `NIXOS_INSTALL_BOOTLOADER=1` into `switch-to-configuration`, instead setting up the bootloader separately myself. I do know that `extlinux`/`syslinux` support direct writing to a disk image file, so perhaps `grub` will be similarly friendly 😄 Also, TBC, I'm fine with keeping a minimal amount of VM in place, as long as most of the work can happen outside of it. As I mention above, even with the two remaining VM calls I currently have in this PR, the standard EC2 image build (i.e., the one you have in your AMI builder script) goes from 25 minutes to ~1 minute on EC2. I estimate I could probably get it down to about ~30s with no VM at all, but marginal benefit vs. marginal cost is small.

My main goal is to make sure that you're roughly on the same page before putting more time in this thing. I'm happy to be responsible for making it good (and not duplicating logic, and keeping it simple, and so on) but it'll be frustrating if I put a bunch of time into it only to have you disagree with the overall effort.
