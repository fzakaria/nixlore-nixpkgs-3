From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When and why did NixOS stop keeping the booted-system bootable?
Date: Wed, 22 Mar 2017 00:25:48 +0000
Message-ID: <24158.c288261218@nixpkgs.nixlore.dev>
In-Reply-To: <24158@nixpkgs.nixlore.dev>
References: <24158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24158#issuecomment-288261218
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes you think the boot system is now garbage collected?

I noted that the store path referred to by `/run/booted-system` is not itself garbage-collected; however, `nix-collect-garbage -d` does remove the symlink to it from `/nix/var/nix/profiles` (1), resulting in the next `nixos-rebuild` that touches the boot menu removing the corresponding boot menu entry, hence my saying that garbage collection causes the boot menu entry to be removed, even though garbage collection does not itself remove the menu entry.

> […] after the next reboot, the "previous" configuration recorded in the GRUB menu could be garbage collected, leading to a broken menu entry.

It seems to me that, currently, `nix-collect-garbage -d` garbage-collects all the system generations not corresponding to `/run/booted-system` or `/run/current-system` (2), leaving all corresponding boot menu entries broken until the next `nixos-rebuild` rebuilds the boot menu; I wouldn't expect it to work any differently were `nix-collect-garbage -d` to leave the `booted-system`'s `/nix/var/nix/profiles` entry in place.

(1): Unless `/run/booted-system` and `/run/current-system` are the same.
(2): Or any others that happen to have GC roots.
