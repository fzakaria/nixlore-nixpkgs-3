From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sun, 28 May 2017 10:09:08 +0000
Message-ID: <26165.c304504590@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-304504590
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, there is still a problem left however. Suppose you'd do this:

1. `nixos-rebuild switch`
2. `nix-collect-garbage -d`
3. `nixos-rebuild switch` (at this point `grub.cfg` will be replaced and there would be no entry for `/run/booted-system`)
4. `nix-collect-garbage -d`
5. `nixos-rebuild switch`, cut the power when old kernels were removed

On the third switch even though kernel from `/run/booted-system` would still exist there would be no GRUB entry for it., so effectively you'd end up without kernels.

The only way this one can be fixed IMO is by always adding a boot entry that says "Generation booted at $date" which points to current `/run/booted-system` when `current-system` != `booted-system`.
