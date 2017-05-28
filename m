From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sun, 28 May 2017 13:21:33 +0000
Message-ID: <26165.c304514455@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-304514455
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current form of `install-grub.pl` isn't safe to power cuts anyway, since there is no `fsync()` in sight to transactionally update any of the files.

But regardless of that, I think you still need to do either do the  "Generation booted at $date" thing or some other flag file in `/boot` to figure out a kernel to keep from the old `grub.cfg` to solve e.g. this:

1. Boot with kernelA.
2. `nix-collect-garbage -d`
3. Fill `/boot` with `nixos-rebuild switch`'ing with different kernels (kernelB1, kernelB2, ...)
4. `nix-collect-garbage -d`
5. `nixos-rebuild switch` with kernelC

Also there is this case to end up with only garbage-collected generations in `/boot`:
1. Boot with configA
2. `nix-collect-garbage -d`
3. `nixos-rebuild switch` to configB
4. `nixos-rebuild test` to configC
5. `nix-collect-garbage`
