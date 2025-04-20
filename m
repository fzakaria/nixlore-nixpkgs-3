From: "fusion44" <fusion44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Sun, 20 Apr 2025 17:43:46 +0000
Message-ID: <80142.c2817270258@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-2817270258
X-GitHub-Login: fusion44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I've followed [this guide](https://nix.dev/tutorials/nixos/distributed-builds-setup.html) to setup the remote builder. `nixos-rebuild switch` doesn't use the builder either automatically nor when I pass `--build-host remotebuild@buildhost --use-remote-sudo`.  Setting `NIX_SSHOPTS` as described above won't help either.

As a workaround, I do a manual build of my config and then do the switch:
`nix build --max-jobs 0 --impure .#nixosConfigurations.myConfig.config.system.build.toplevel`
