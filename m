From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos on hyperv: load proper modules and make installer use the module
Date: Sun, 30 Sep 2018 14:12:43 +0000
Message-ID: <47482.c425723625@nixpkgs.nixlore.dev>
In-Reply-To: <47482@nixpkgs.nixlore.dev>
References: <47482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47482#issuecomment-425723625
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The memory issue was addressed in https://github.com/NixOS/nix/commit/2825e05d21ecabc8b8524836baf0b9b05da993c6 so the overcommit workaround should no longer be needed - this isn't specific to hyperv.

> I'm not even sure if my machine is BIOS- or UEFI-based

It's not about the host machine - the VM can be created as gen1 (BIOS) or gen2 (UEFI).

With the mentioned PR, there really shouldn't be anything needed to boot on HyperV - it should just work. Then you guide could cover file sharing as well as the gen1/gen2 distinction for the boot loader.
