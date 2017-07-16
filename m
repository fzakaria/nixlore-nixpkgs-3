From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Sun, 16 Jul 2017 16:20:07 +0000
Message-ID: <27065.c315619852@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-315619852
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that instead of using
`nix.nixPath = [ "nixpkgs-overlays"];` on nixOS one can use `nixpkgs.overlays = [...]`, which according to the [documentation](https://nixos.org/nixos/options.html#nixpkgs+overlays) is pretty much what I was hoping to get out of changing `nixpkgs-overlays` to a list.

> List of overlays to use with the Nix Packages collection.

So it seems instead of having `nixpkgs-overlays` be a list, one can set the list `nixpkgs.overlays`
(Am I the only one that thinks this is confusing?):
```
nix.nixPath = [ 
  "nixpkgs=https://nixos.org/channels/nixos-17.03/nixexprs.tar.xz"
  "nixos-config=/etc/nixos/configuration.nix"
  "knedlsepp-overlays=https://github.com/knedlsepp/nixpkgs-overlays/archive/master.tar.gz"
];
nixpkgs.overlays = [ (import <knedlsepp-overlays>) ];
```
Still there is the issue, that the overlay will only be updated after a `nix-collect-garbage`
