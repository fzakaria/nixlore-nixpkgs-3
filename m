From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Wed, 06 May 2020 11:29:08 +0000
Message-ID: <38635.c624594764@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-624594764
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am running a 1GB RAM 1VCPU server.
> 
> Does nix have minimum server requirements? If yes, what are they?

I'm not very experienced, but I think it's 3 GiB RAM nowadays (if not evaluating/building nix expressions remotely, i.e. run `nixos-rebuild --target-host HOST` from another machine).
 
> P.S. I also run out of memory with commands for specific packages as well such as `nix-env -qa firefox` or even package installation like `nix-env -i subversion`

_P.S.
It may sound quite contradictory (and regardless of the RAM usage) but **`nix-env`** is very unlikely the tool you want to provision your server with. As it does not comprise the best of declarative features NixOS can provide. Perhaps, it's one of the reasons `nix-env` can receive less care and performance fixes._
