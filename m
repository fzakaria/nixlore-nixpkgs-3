From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 12:55:18 +0000
Message-ID: <50891.c651772262@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-651772262
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IMHO this is waaay too complex and specialized to have in the nixpkgs repository. I think it would be better to have this kind of module in a separate repository (e.g. as a flake).
> 
> I'll reduce this to take a list of entries, then, and put the `lib/` code into a separate repository. Nix flakes wasn't an option back then and the only reason to have it in `lib/` was that I did not find another way to make the functionality available to the user.

Referring to other flakes from inside nixpkgs probably isn't an option for quite some time.

Mainline nix doesn't support flakes yet, and `minver.nix` is still on 2.2 - so whatever code is added, it'd need to be compatible with Nix 2.2.

Adding config format generators to nixpkgs, not parsers, is probably fine, and has been done for many formats (see `lib/generators.nix`).

I agree the `tinydns` config format isn't generic enough to live in `lib/generators.nix` - but I wouldn't be opposed to  having it in a `nixos/modules/services/networking/tinydns/lib.nix`, for example.
