From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sun, 26 Aug 2018 18:55:54 +0000
Message-ID: <45345.r149547426@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#pullrequestreview-149547426
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `installer-child.nix` file is mostly a copy of the `installer.nix` file. This seems a bit wasteful, and will not be able to get value from updates to the `installer.nix` tests.

It should be possible to integrate the child configurations tests directly into `installer.nix`; using the appropriate hooks to add the additional test commands. Though, I must think you already explored the possibility: were there anything stopping you from integrating? What needs to be done to integrate them better?

Furthermore, I would like to see an additional test for the child configurations using EFI grub; in theory there shouldn't be any differences, but building both tests *ensures* it will also work on EFI.

* * *

As for `install-grub.pl`, the changes are minimal, and seems to replicate the previous behaviour, which is *assumed to be correct* for this review.

This will create a bigger feature-support gap between grub and the other bootloaders, but it shouldn't really concern you an neither concern this PR, though it maybe will need to be somehow documented.
