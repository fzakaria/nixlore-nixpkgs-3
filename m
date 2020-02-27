From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] nixos/parsoid: fix service by reinstating nodePackages.parsoid
Date: Thu, 27 Feb 2020 14:22:14 +0000
Message-ID: <81022.c591997079@nixpkgs.nixlore.dev>
In-Reply-To: <81022@nixpkgs.nixlore.dev>
References: <81022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81022#issuecomment-591997079
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to not update any packages in `nodePackages`, result is that packages are only added to the set. Parsoid seems to work and I believe this shouldn't cause any existing package to break? Please take a look!

If this is not the way to go I see two alternatives:
* make the parsoid build independent of `nodePackages` ([like](https://github.com/otevrenamesta/otevrenamesta-cz-configuration/blob/fab32b5c95f631a4cb8aa174b61fd9cdbecb8b4a/modules/parsoid_.nix#L13), [here](https://github.com/otevrenamesta/otevrenamesta-cz-configuration/tree/fab32b5c95f631a4cb8aa174b61fd9cdbecb8b4a/packages/parsoid))
* drop the NixOS module in 20.03 as no module is probably better than broken one.
