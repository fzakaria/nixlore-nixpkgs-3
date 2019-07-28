From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Sun, 28 Jul 2019 09:05:29 +0000
Message-ID: <64368.c515745978@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-515745978
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aah, so it turns out that nixos-hardware disables the setting if tlp is enabled:
> 
> https://github.com/NixOS/nixos-hardware/blob/54268d11ae4e7a35e6085c5561a8d585379e5c73/common/pc/laptop/default.nix#L6-L10
> 
> So either disabling tlp or configuring tlp itself to set the governor you want should fix the problem.

Hey,
thanks - enabling `tlp` in the nixos `configuration.nix` and providing some `extraConfigs` like setting the governor seems to work as expected.

It may be worth to add a hint in to the `powerManagement` and / or `powerManagement.cpuFreqGovernor` settings ;-)
