From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall.extraCommands is not of mergeable type
Date: Fri, 17 Aug 2018 08:04:14 +0000
Message-ID: <45024.c413790120@nixpkgs.nixlore.dev>
In-Reply-To: <45024@nixpkgs.nixlore.dev>
References: <45024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45024#issuecomment-413790120
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is of type `lines`
https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/services/networking/firewall.nix#L463-L474

The problem you experience is that module system doesn't know in which order to merge your definitions. It won't merge them based on module order, because module order is irrelevant for module system.

What you want is to apply ordering - `mkAfter`, `mkBefore` and generic `mkOrder` to your definitions. Example:

https://github.com/NixOS/nixpkgs/blob/139924308181c0ad1b7b27d1e22e15e25b04f7ba/nixos/modules/services/networking/ssh/sshd.nix#L424

I agree that error description should be more descriptive on how to solve this issue. This issue is known, https://github.com/NixOS/nixpkgs/issues/15747, but nobody have volunteered yet to work on this.
