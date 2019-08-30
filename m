From: "alex-giusi-tiri" <alex-giusi-tiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete systemConfig kernel parameter?
Date: Fri, 30 Aug 2019 14:30:00 +0000
Message-ID: <60184.c526623458@nixpkgs.nixlore.dev>
In-Reply-To: <60184@nixpkgs.nixlore.dev>
References: <60184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60184#issuecomment-526623458
X-GitHub-Login: alex-giusi-tiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to have it kept, for backward-compatibility for those menu entries that actually need it, just in case (even if they are that old!). Please keep it!
However, there is an alternative option, I think: a Nix (/etc/nixos/configuration.nix) option could be created to indicate whether to include this boot parameter.
Or, perhaps, ideally, try to detect which entries need it.
However, even so, I would like to still keep the Nix option available.
I am thinking that two booleans would be enough:
Something like this:
- "enabled": to declare whether it would be added at all; and:
- "needed": to declare when it should be added: always, or only if needed.

I don't currently know everything which is involved in generating grub.cfg, but it seems that all the menu entries are regenerated each time grub.cfg is regenerated.
I don't know if all previous menu entries need to be regenerated as well (if things would break if not done), or if that's how it is at the moment.
If they do not need to be regenerated, and if it is possible to implement, then, I think that, ideally, only the new entry should be generated, and all the previous ones should be left unchanged (unless a NIx option and/or command-line option (overriding the Nix one) would be provided for nixos-rebuild).

I think that there could be new options (NIx and/or command-line) made if it is needed to regenerate previous menu entries (as preferred/required).

Or, perhaps (better?), integrate grub.cfg into the Nix store, and have /boot/grub/grub.cfg a (hard/symbolic) link? Is Grub able to read symbolic links? Or maybe have it a hard link? And, maybe have the grub.cfg in the store copied only when /boot is on a different partition (because a hard link does not work across filesystems)? ...and, there could be (Nix/command-line) options for that too...
(Or, fix Grub to be able to read symbolic links. Or, fix, if possible, to make a hard link across filesystems ...)

:-)
