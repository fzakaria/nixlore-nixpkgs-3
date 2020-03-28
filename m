From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The package amdgpu-pro is packaged for any kernel version even though kernel version is fixed
Date: Sat, 28 Mar 2020 09:37:22 +0000
Message-ID: <79562.c605419860@nixpkgs.nixlore.dev>
In-Reply-To: <79562@nixpkgs.nixlore.dev>
References: <79562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79562#issuecomment-605419860
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte, any pointers welcome! I have contributed some packages to nix, but never touched anything related to nixos modules or even the kernel. Can't promise I'll have a lot of time to spend on this, but let's see how it goes.

So you'd say I should try and adapt this for the 5.3 kernel? 

The official package one can download from AMD is still an archive of `.deb` files, so I assume most of the logic in the [current package][pkg] still applies. The patches probably don't and might be obsolete or need updates. The [NixOS module][mod] seems simple enough given some time to research what all the properties mean and where they come from. I've seen #46765, and its diff seems like a good list of files I need to touch.

The real question is: How can I test anything I do? I have no clue how to use my local checkout as system channel.

[mod]: https://github.com/NixOS/nixpkgs/blob/758f81df44723fd6b542ac47abcb2e352281b5eb/nixos/modules/hardware/video/amdgpu-pro.nix
[pkg]: https://github.com/NixOS/nixpkgs/tree/758f81df44723fd6b542ac47abcb2e352281b5eb/pkgs/os-specific/linux/amdgpu-pro
