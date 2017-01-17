From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 04:04:48 +0000
Message-ID: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes much of the make-disk-image.nix logic (and thus most NixOS image building) to use LKL to set up the target directory structure rather than a Linux VM. The only work we still do in a VM is less IO-heavy stuff that while still time-consuming, is less of the overall load. The goal is to kill more of that stuff, but that will require deeper changes to NixOS activation scripts and switch-to-configuration.pl, and I don't want to bite off too much at once.

On my test EC2 instance, the old image building code took about 25 minutes (see #20471), and this takes a little less than a minute. I've been testing it as follows:

```shell
time nix-build nixos/ --no-out-link -A config.system.build.amazonImage --arg configuration "{ imports = [ ./nixos/maintainers/scripts/ec2/amazon-image.nix ]; ec2.hvm = true; }"
```

Things I'm unsure about and would appreciate comments on:

1. Whether this actually produces an image that doesn't have subtle issues. I'm not so much concerned about the filesystem (since I'm using the Linux filesystem drivers) but I did hack up nixos-install.sh and might have missed something.
2. Whether I can kill the last two uses of the VM
3. Whether the `fakechroot` + `nix-env` is actually necessary. If I'm just doing `--set` with no previous generations, is `nix-env` doing anything beyond making two symlinks? Not doing it myself future-proofs this code a bit if the link scheme changes someday, but that also seems unlikely.

Things I still need to do before I take the WIP marker off:

1. More testing
2. Add back support for `qcow2`, which I'd probably do as a post-VM conversion with `qemu-img` now that I touch image files directly and LKL doesn't understand anything but a flat image
3. Possibly refactor the `nixos-install.sh` logic to share the core bits and pieces with this work, so we don't risk getting out of sync. I'd however rather do that as a follow-up PR to keep moving parts to a minimum.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21943
base-commit: 2262763b1a52ae383deeee3b062dd13e5721dbd1
