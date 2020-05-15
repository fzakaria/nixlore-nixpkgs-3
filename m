From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 15 May 2020 00:10:45 +0000
Message-ID: <86376.c628950678@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-628950678
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can build the manual through release.nix, e.g. `nix-build nixos/release.nix -A manual.x86_64-linux`.

Alternatively, to check more things than just the manual, you can also build a "dummy" nixos system with `nix-build nixos/release.nix -A dummy`. This builds a basically empty nixos system, but that way, you can make sure you're not breaking basic nixos evaluation.
