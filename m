From: "akavel" <akavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos on hyperv: load proper modules and make installer use the module
Date: Fri, 28 Sep 2018 20:29:43 +0000
Message-ID: <47482.c425556984@nixpkgs.nixlore.dev>
In-Reply-To: <47482@nixpkgs.nixlore.dev>
References: <47482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47482#issuecomment-425556984
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would you think about also adding an option in the hypervGuest section which would trigger `boot.kernel.sysctl."vm.overcommit_memory" = "1";`? Per my [notes on nixos-hardware](https://github.com/NixOS/nixos-hardware/tree/master/microsoft/hyper-v), I had to do this to avoid a problem with `nix-env -i` running out of memory (see also https://github.com/NixOS/nix/issues/421). I imagine it could be disabled by default, but adding it there might make it easier for people to make their own decision.

Sorry I'll not be able to test this, but I uninstalled HyperV from my Windows notebook in the end, as I grew tired of trying to use NixOS that way (the machine had too little memory to do this comfortably while also "living normally" with a memory-hungry web browser on Windows).

Would you mind also editing the relevant [nixos-hardware "guide"](https://github.com/NixOS/nixos-hardware/tree/master/microsoft/hyper-v) to take into account your simplifications after this PR hopefully gets merged?

As to [your comment about BIOS vs. UEFI](https://github.com/NixOS/nixpkgs/commit/85e507ebeaa1958d04335c38ded126093a1fb409#commitcomment-30690540), I'm not even sure if my machine is BIOS- or UEFI-based... so won't be able to discuss this more too, I'm afraid... I just dumped into nixos-hardware whatever I found helped me, in hope that other people might find it useful too...
