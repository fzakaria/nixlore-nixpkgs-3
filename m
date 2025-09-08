From: "GrandtheUK" <GrandtheUK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI installation using rEFInd
Date: Mon, 08 Sep 2025 11:03:00 +0000
Message-ID: <28642.c3265771776@nixpkgs.nixlore.dev>
In-Reply-To: <28642@nixpkgs.nixlore.dev>
References: <28642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28642#issuecomment-3265771776
X-GitHub-Login: GrandtheUK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/GrandtheUK/refind-nix by [@GrandtheUK](https://github.com/GrandtheUK) has a more or less implementation of what we should be aiming for (using the official installer script). But this is fine as a starter, for now.

Right now the module seems to have broken on my laptop where i was using it (probably because of an incorrectly set Stateversion thinking about it. it's chekcing the wrong directory for the system profiles now and i'm unsure how i'd proceed to fix. 

i don't know too much about how it works all i did was fix up @betaboon's gist for a refind install script and package it in a flake (since that's what i'm using). i've reverted my own install to grub in the meanwhile since neither the config nor files can be properly created.

> [@GrandtheUK](https://github.com/GrandtheUK) would you be willing to upstream your module?

Would need to be reworked from a flake into the normal nixpkgs format for a PR and not all the code is mine to submit as mentioned before. Also some things may need to be reworked such as how kernel images and initramfs are accessed, since currently they are always copied to. If anyone wanted to assist on the flake repo so that a more nixpkg friendly format could be made i'd be willing to accept to get refind better supported on nix since it mostly works fine
