From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Thu, 05 Jul 2018 00:04:46 +0000
Message-ID: <42748.c402574064@nixpkgs.nixlore.dev>
In-Reply-To: <42748@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#issuecomment-402574064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a neat way to debug such things:
- Go to the nixpkgs checkout with your changes and write a simple `configuration.nix` in there (e.g. `{ services.neo4j = { enable = true; directories.home = "/foo"; }; }`)
- Assign an alias like `alias ev="nix-instantiate --eval nixos --arg configuration ./configuration.nix -A"`
- Use it to query values (use tab-completion for maximum comfyness):
  - `ev options.services.neo4j.directories`
  - `ev config.system.build.toplevel` to do a system evaluation

I usually also add `{ fileSystems."/".device = "x"; boot.loader.grub.device = "nodev"; }` to the config, to make the system evaluation happy and not throw assertions.
