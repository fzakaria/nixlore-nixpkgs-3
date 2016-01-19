From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Tue, 19 Jan 2016 21:57:46 +0000
Message-ID: <12339.c173001086@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173001086
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added you as a maintainer for DFHack, cherry-picked your Phoebus theme and converted it to a derivation and added `extraPackages` argument for the DF wrapper. As you can see, it results in pretty much no extra code (rather, it unifies `dfhack` handling with that of themes and `dwarf-fortress` itself) and uses our `buildEnv` function to do all the heavy lifting.

I think that we may just leave it as-is w.r.t. symlinks -- after some thought, getting rid of them would be a tough job, and would likely require patch for `libgraphics` (assuming it is the library DF uses for IO; if it does it by itself, there's no way besides asking Toady to add necessary support).

Regarding the second question: any new theme (or any other "replace DF files" thing) can be just packaged as an ordinary derivation (using `stdenv.mkDerivation`), also exposing DF version it supports via `passthru.dfVersion`. The result should be bunch of files and directories in `$out` which are to be overlayed on (i.e. `data`, `raw` etc.).  Then you can add it to `extraPackages` of the wrapper and that's it!

An example for Dwarf Fortress with DFHack and Phoebus theme (test it with `nix-build test.nix`):

```
{ pkgs ? import ./. { } }:
pkgs.dwarf-fortress.override {
  enableDFHack = true;
  extraPackages = [ pkgs.dwarf-fortress-packages.phoebus-theme ];
}
```

EDIT: Oh, and I've also updated everything for the new DF version!
