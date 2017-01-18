From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Wed, 18 Jan 2017 16:35:08 +0000
Message-ID: <21943.c273526778@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273526778
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin The main issue is that I don't want `make-disk-image` to duplicate `nixos-install` since that's a maintenance headache. Now, we can probably get most of `nixos-install` to work fine using a user namespace without too much trouble. (In fact, with Nix 1.12, `nixos-install` probably won't even need to set up a chroot anymore since it can just do `nix-env --store local?root=/mnt ...` etc.). However, the real problem is installing the bootloader. I don't see a clean way to do that outside of a VM without tricks. (Can `grub-install` install to a regular file instead of a block device?)
