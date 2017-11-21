From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: enableParallelBuilding now effective
Date: Tue, 21 Nov 2017 08:31:59 +0000
Message-ID: <31887.c345952894@nixpkgs.nixlore.dev>
In-Reply-To: <31887@nixpkgs.nixlore.dev>
References: <31887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31887#issuecomment-345952894
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please confirm that `/etc/nix/nix.conf` contains `build-cores = 0`. `nix-shell '<nixpkgs>' -A linux --run 'echo $NIX_BUILD_CORES'` should print the actual number of cores on the machine (without this PR). `NIX_BUILD_CORES` is set by Nix: https://nixos.org/nix/manual/#part-command-ref
