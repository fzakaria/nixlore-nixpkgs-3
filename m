From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Sat, 23 May 2020 14:10:22 +0000
Message-ID: <50300.c633061215@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-633061215
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann hmmh, that could work, but then it shouldn't be a template unit, and have a condition on that file to exist. Still, `/run/next-boot-system` introduces yet another magic NixOS-specific symlink, where it doesn't necessarily need to be.

The `kexec-load@.service` template unit from the archlinux wiki is just a fancy way of telling systemd to `kexec --load` a new kernel doing the real kexec, by doing this in a unit that's added to `kexec.target`.

We should be able to do the same by just adding a non-templated unit to a fixed location in `/run/systemd/system` (and adding it to `kexec.target`).

We could also try to invoke `kexec --load` (without the  `--exec` argument of course) on `kexec`-able platforms during `nixos-rebuild boot` to load the "next-boot" kernel, initrd and cmdline into memory.
