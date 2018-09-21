From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] links2: 2.16 -> 2.17
Date: Fri, 21 Sep 2018 05:10:28 +0000
Message-ID: <47000.c423415060@nixpkgs.nixlore.dev>
In-Reply-To: <47000@nixpkgs.nixlore.dev>
References: <47000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47000#issuecomment-423415060
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use Cachix; it wants to write to `nix.conf` (which is a symlink to store in my case).

Maybe also include a `nix-store` command for one-shot use of Cachix in the template? 

```
nix-store -r /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17 \
    --option binary-caches 'https://cache.nixos.org/ https://r-ryantm.cachix.org/' \
    --option trusted-public-keys '
      r-ryantm.cachix.org-1:gkUbLkouDAyvBdpBX0JOdIiD2/DP1ldF3Z3Y6Gqcc4c=
      cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
   '
```
worked for me.
