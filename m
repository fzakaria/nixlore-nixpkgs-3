From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shake: add new package
Date: Mon, 17 Aug 2015 09:52:20 +0000
Message-ID: <9283.c131757223@nixpkgs.nixlore.dev>
In-Reply-To: <9283@nixpkgs.nixlore.dev>
References: <9283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9283#issuecomment-131757223
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, are you aware of the fact that we have every single Hackage package available in Nixpkgs? Including `shake`:
```
$ nix-env -f "<nixpkgs>" -iA haskellPackages.shake --dry-run
(dry run; not doing anything)
installing ‘haskell-shake-0.15.5’
these paths will be fetched (1.91 MiB download, 24.00 MiB unpacked):
  /nix/store/2x57szbgqxa4r3vp1bxrkdmpippgj9bq-haskell-shake-0.15.5
  /nix/store/a41blipc7wswww2bp9786j6z4wq9m21f-haskell-js-jquery-1.11.3
  /nix/store/c8lb619xd8pqbyk80fw8lw707g7v7k4p-haskell-js-flot-0.8.3
```
Maybe http://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download-by-type/doc/manual#users-guide-to-the-haskell-infrastructure is helpful getting up to speed with our infrastructure?
