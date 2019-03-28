From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Thu, 28 Mar 2019 18:49:38 +0000
Message-ID: <57936.c477725591@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-477725591
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope I can help explain this a bit.

Nix has two relevant settings with regards to how your CPU cores will be utilized: [`max-jobs`](https://nixos.org/nix/manual/#conf-max-jobs) and [`cores`](https://nixos.org/nix/manual/#conf-cores). 

 - `max-jobs` dictates how many separate derivations will be built at the same time. If you set this to zero, the local machine will attempt to do no builds (forcing it to be built remotely.)
 - `cores` dictates how many cores each derivation is allowed to use. If you set this to zero, the builds will be given access to all the cores of your system. This setting determines the value of `NIX_BUILD_CORES` (if cores == 0 then the total number of cores in the system, else the literal value of the `cores` setting.)

The total number of consumed cores is a simple multiplication, `cores * max-jobs` (unless `cores` is 0... in which case `total-system-cores * max-jobs`)

The balance on how to set these two independent variables depends upon each builder's workload and hardware. Here are a few example scenarios on a machine with 24 cores:

`max-jobs` | `cores` | `NIX_BUILD_CORES` value | maximum possible simultaneous processes | Result
-- | -- | -- | -- | --
1 | 24 | 24 | 24 | One derivation will be built at a time, each one can use 24 cores. Undersold if a job can’t use 24 cores.
4 | 6 | 6 | 24 | Four derivations will be built at once, each given access to six cores.
12 | 6 | 6 | 72 | 12 derivations will be built at once, each given access to six cores. This configuration is over-sold. If all 12 derivations being built simultaneously try to use all six cores, the machine's performance will be degraded due to extensive context switching between the 12 builds.
24 | 1 | 1 | 24 | 24 derivations can build at the same time, each using a single core. Never oversold, but derivations which require many cores will be very slow to compile.
24 | 0 | 24 | 576 | 24 derivations can build at the same time, each using all the available cores of the machine. Very likely to be oversold, and very likely to suffer context switches.

Right now, it is up to the builders to respect host's requested cores-per-build by following `$NIX_BUILD_CORES`. By forcing this to be `1`, Rust compilations will not adequately utilize Hydra's build resources, wasting (for big-parallel aarch64) up to 44 available cores.

I don't believe Nix currently reduces the actual, total number of available cores with something like `taskset`, but it certainly could.

Does this help?

_ps: ~I'm duplicating this over in the Nix manual now.~ I have duplicated this in the Nix manual: https://github.com/NixOS/nix/pull/2749_
