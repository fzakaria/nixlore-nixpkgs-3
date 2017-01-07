From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra not building - known issue, but no warning in manual for hydra
Date: Sat, 07 Jan 2017 04:51:56 +0000
Message-ID: <21424.c271063010@nixpkgs.nixlore.dev>
In-Reply-To: <21424@nixpkgs.nixlore.dev>
References: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424#issuecomment-271063010
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 I cannot enable services.hydra because the hydra package won't build. I get the same error as OP.

Hydra wasn't in 16.03 but I could still get it working by following the wiki, now it's broke :(

EDIT: hydra.nixos.org itself doesn't seem to be building hydra at this time: http://hydra.nixos.org/job/nixpkgs/trunk/hydra.x86_64-linux

Another problem is that if I declare my own hydra package the module the hydra source comes with [hydra-module.nix](https://github.com/NixOS/hydra/blob/master/hydra-module.nix) will cause a conflict with the definition of in nixpkgs.
