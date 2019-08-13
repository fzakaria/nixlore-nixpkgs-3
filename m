From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Tue, 13 Aug 2019 07:32:21 +0000
Message-ID: <59342.c520723375@nixpkgs.nixlore.dev>
In-Reply-To: <59342@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#issuecomment-520723375
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I would very much like to reproduce the error locally. Looking at ofborg's repo, I ran this script
```
#!/bin/sh
# --argstr system thesystem 
HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./nixos/release.nix -A manual --option restrict-eval true --option build-timeout 1800 --show-trace
```
to no avail (it succeeds).

EDIT: got a solution on IRC
