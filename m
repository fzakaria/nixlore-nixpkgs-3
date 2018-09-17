From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests don't show segfaults since the transition to nix 2.0 and nixos-enter
Date: Mon, 17 Sep 2018 17:23:28 +0000
Message-ID: <46763.c422100095@nixpkgs.nixlore.dev>
In-Reply-To: <46763@nixpkgs.nixlore.dev>
References: <46763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46763#issuecomment-422100095
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note:

Applying the `mkdir -p /mnt/tmp` bit to the grub1 *with the currently non-fixed failing grub1* test makes the segfaults show up in the installer tests.

Either:

  * I was wrong in assuming the segfault should show up (it fails elsewhere due to lack of `/tmp`).
  * `/tmp` is required to show segfaults in the chroot.

*To be investigated further.*
