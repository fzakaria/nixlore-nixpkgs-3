From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs-0.4.8-gxdeps broken on unstable
Date: Mon, 17 Apr 2017 00:02:40 +0000
Message-ID: <24704.c294381723@nixpkgs.nixlore.dev>
In-Reply-To: <24704@nixpkgs.nixlore.dev>
References: <24704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24704#issuecomment-294381723
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mateon1 my point is that if a Nix _build_ (not a fixed-output derivation) is trying to talk to the internet, then it's violating the Nix contract and will fail on e.g., Hydra. Only fixed-output derivations are allowed to talk to the network, and Nix on Hydra (and many user machines) actively prevents builds from talking to to the outside world.

Edit: my bad, it is a fixed-output derivation so I'll shut up now 😄
