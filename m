From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to run containers on different "channels" from their hosts
Date: Sat, 15 Aug 2015 08:28:55 +0000
Message-ID: <7467.c131315577@nixpkgs.nixlore.dev>
In-Reply-To: <7467@nixpkgs.nixlore.dev>
References: <7467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7467#issuecomment-131315577
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin , I think this would be doable by adding an additional option to specify a different nixpkgs sources that you want to use.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containers.nix#L134

If you only want a different set of packages, but keep newer modules, then you should only set the following option:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix#L75
