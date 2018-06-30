From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Sat, 30 Jun 2018 00:22:58 +0000
Message-ID: <42793.c401503805@nixpkgs.nixlore.dev>
In-Reply-To: <42793@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793#issuecomment-401503805
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil: The reason the installer tests now fail is because it's still referring to the [previous grub derivation](https://github.com/NixOS/nixpkgs/blob/9137f83880a209b9e2e308b1a27486026e8aac4f/nixos/tests/installer.nix#L252-L253). It's probably a good idea to use `config.system.build.grub` instead there.
