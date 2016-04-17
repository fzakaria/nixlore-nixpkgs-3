From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Sun, 17 Apr 2016 23:13:04 +0000
Message-ID: <14740.c211127153@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-211127153
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan yes, as we rebrand from from our old project name over to Cerana, we're also looking at replacing our old build system with using Nix/NixOS/Nixpkgs as the substrate. Cerana's model is to boot most of the cluster over the network and the build system we'd be replacing currently generates a kernel and ramdisk with no need for obtaining an additional squashfs.

Ultimately I'm trying to build a live environment rather than an installer that lives entirely in memory and consists of only a kernel and ramdisk.

There's a ton of customization to our old build system that would we get mostly for free from Nixpkgs if I get all the other pieces into place. I'm hopeful that various pieces of our work will in turn be of value to the broader Nix community.
