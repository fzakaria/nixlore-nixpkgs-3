From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20191127 -> 0.0.20191212
Date: Sat, 14 Dec 2019 07:26:43 +0000
Message-ID: <75565.c565691705@nixpkgs.nixlore.dev>
In-Reply-To: <75565@nixpkgs.nixlore.dev>
References: <75565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75565#issuecomment-565691705
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding nftables: Nix only has fixed dependencies for packages, there is no either/or without moving the PATH wrapper outside of the package itself. However I don't consider that a practical problem for nftables user on NixOS. If they use the nftables module (https://nixos.org/nixos/options.html#networking.nftables.enable) than they will have `nft` in `$PATH`. For non-NixOS nix user the userland tools are not a good option anyway: Since the kernel modules have to be installed from their distribution package manager, they should install wireguard-tools using the same to match the version.
