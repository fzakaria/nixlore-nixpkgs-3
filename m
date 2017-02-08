From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 01:20:55 +0000
Message-ID: <14680.c278199522@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278199522
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin I kind of swapped this out of my memory, sorry. The sequence of commands is complete as I recall, executed on arch linux. If you want nixos-install, I'd think running init would be redundant. The point is to get into an environment where all the tools required to do the install are available (extracting from the iso has to give you everything you need, provided the ISO works at all). If Nix store paths resolve as expected (i.e., `/nix/store` is available on the host), I'd expect to be able to run the nixos-install command without chrooting first, but it's hard to tell because I don't know the state of your system.

In the steps I posted, you could instead of chrooting, copy the `nix` directory to `/nix` on the host and proceed from there, without chrooting. You'd then prepare the partition, mount it and any other filesystem on `/mnt`, then call `/nix/store/whatever/bin/nixos-install /mnt`.
