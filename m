From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Mon, 21 Dec 2026 18:38:05 +0000
Message-ID: <601907.c7922650792@nixpkgs.nixlore.dev>
In-Reply-To: <601907@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907#issuecomment-7922650792
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > luarocks-packages-updater formatted generated-packages.nix with whichever nixfmt it was built with,for example the channel's in nix-shell -p luarocks-packages-updater
> 
> so basically if you use an outdated luarocks-packages-updater, you get outdated formatting ? ci/treefmt.nix refers to nixpkgs' treefmt, it's not overriden so tying our implementation to ci/default.nix in python code changes a build time decision into a runtime one. At least the former triggers an error before use.
> 
> So maybe it's best we replace nixfmt in pkgs/by-name/lu/luarocks-packages-updater/package.nix with the treefmt from ci/default.nix ? and we run treefmt instead of nixfmt so we get nixf-diagnose as well ?
> 
> > Package sets kept outside Nixpkgs still use nixfmt.
> 
> That's nice since it's a usage I would like to keep (and use from times to times). I would check before merging though.

`ci/default.nix` builds against the separate nixpkgs pin in `ci/pinned.json`, and `pkgs/by-name/` packages can't reference `ci/` (`nixpkgs-vet` rejects it). Putting `treefmt` / `nixf-diagnose` directly in `package.nix` would still drift from `ci/treefmt.nix` and from whatever channel `nix-shell -p luarocks-packages-updater` came from.

Runtime `nix-build ci -A fmt.pkg` felt like the only way to reliably match CI, though I agree it's a tradeoff.
