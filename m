From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Wed, 25 Jan 2023 16:45:29 +0000
Message-ID: <62832.c1403911842@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-1403911842
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine the current Flakes support of `nixos-rebuild` works kind of like that, practically mandating a pin (via `flake.lock`): the flake has an output named `nixosConfigurations` which contains named fully-evaluated NixOS configs, and they are applied by `nixos-rebuild --flake /path/to/flake#configName`. What do you think of that?
