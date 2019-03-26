From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeModulesClosure referencing nonsensical modules
Date: Tue, 26 Mar 2019 20:56:21 +0000
Message-ID: <57421.c476848664@nixpkgs.nixlore.dev>
In-Reply-To: <57421@nixpkgs.nixlore.dev>
References: <57421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57421#issuecomment-476848664
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing is parsing `kernelParams`, `dm_mod` is added to `kernelModules` in all non-containers, see https://github.com/NixOS/nixpkgs/blob/0eb2c1927e07cf1b5d5abb047bba76e99d56a516/nixos/modules/system/boot/kernel.nix#L234-L237

I feel like the error is somewhere in the https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/kernel/modules-closure.sh script, there the `modinfo` command happens.
