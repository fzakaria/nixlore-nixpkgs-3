From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Fri, 19 Jan 2018 12:48:54 +0000
Message-ID: <33940.c358957693@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-358957693
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij do you have to then choose after booting into the boot loader a second time to select the init?

Well, you could implement that, but ATM neither Guix nor SLNOS do such things. I find the idea somewhat crazy.

My point is that boot menu generator should be a separate tool, not a nixos module.

* nixos module should simply dump a versioned JSON/S-expr/XML/whatever description of the boot configuration in profile root,
* `update-grub` tool should be mostly independent tool that parses those dumps, generate menus and updates GRUB.

In SLNOS we do a kind of MetaNixOS approach to this (because imagine having to work with two slightly different versions of NixOS --- upstream and SLNOS --- at the same time).
Instead of having `nixos-rebuild` do all the things NixOS's `nixos-rebuild` does and break the bootability of its slightly different sibling by regenerating the wrong boot menu entry, we make `nixos-rebuild` do only the rebuild. The rest of it is handled with a separate tool that knows about both ways of doing boot things.

I think that is actually the proper way to do things even if you don't want to run slightly different siblings, because if you rewrite everything boot-related to be this way you can then, for instance, pack two different OSes on a single ISO with a common boot menu (* not yet in SLNOS), properly kexec between different OSes, generate properly updating PXE menus from profiles that change frequently, etc.
