From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with hashes for Node packages
Date: Mon, 23 Jul 2018 19:05:36 +0000
Message-ID: <44002.c407167100@nixpkgs.nixlore.dev>
In-Reply-To: <44002@nixpkgs.nixlore.dev>
References: <44002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44002#issuecomment-407167100
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Is it better to rely on nix-channels instead of specifying versions like `1.5.3` or `1.6.0`?

If yes, it's easy to keep channels and `nix-env` in sync for a NixOS system: just use the preset `nixpkgs` channel.

But for Darwin or Ubuntu using Nix pkgs, it's a little more tricky. For these systems, I think `nixpkgs` tracks `https://nixos.org/channels/nixpkgs-unstable`. **If I update my channels, `nix-env` and `node2nix` will get out of sync.** So I need to use a channel corresponding to my version of `nix-env`  (for version `1.11.16`, it'd be `https://nixos.org/channels/nixos-17.09`). Then I must tell any node packages to use the nixos channel, e.g., `nixos.nodePackages.node2nix` and `nixos.nodePackages.eslint`.
