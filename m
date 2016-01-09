From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: darktable: add version 2.0.0
Date: Sat, 09 Jan 2016 13:41:53 +0000
Message-ID: <11982.c170240652@nixpkgs.nixlore.dev>
In-Reply-To: <11982@nixpkgs.nixlore.dev>
References: <11982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11982#issuecomment-170240652
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx Do you mean introducing something like this in `pkgs/top-level/all-packages.nix`?

``` nix
darktable1 = …;
darktable2 = …;
darktable = if (versionAtLeast config.system.stateVersion "16.xx") then darktable2 else darktable1;
```

My approach would be to just have darktable-2 here. It will end up in the unstable channel, which is here for that. The 1.x version will continue to be present in `nixos-15.09` for users who require a stable solution.

@ikervagyok (in reply to https://github.com/lancelotsix/nixpkgs/commit/5354617c9096ae22aa4221782007b2539c369344#commitcomment-15354657), feel free to cherry-pick from https://github.com/lancelotsix/nixpkgs/commit/b547cd59f30c3eace42b5e630d2e62cd7db1d872 (this one also removes the `libraw1394` dependency) and add an independent commit to introduce `osm-gps-map` in the package set
