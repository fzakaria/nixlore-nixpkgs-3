From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Fri, 14 Aug 2020 04:34:34 +0000
Message-ID: <51258.c673878003@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-673878003
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using good ol' stateful Wireguard interface configuration on my laptop with interactive `wg-quick` on the command line.  It also didn't work for me but adding this line from the NixOS module to my `configuration.nix` made it work: 
https://github.com/NixOS/nixpkgs/blob/05195accdc596c6c9eadfa7d283d7b780f87f96f/nixos/modules/services/networking/wg-quick.nix#L309
