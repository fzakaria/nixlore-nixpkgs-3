From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3: Fix python package not being pinned
Date: Fri, 17 Jan 2020 22:14:02 +0000
Message-ID: <77701.c575815974@nixpkgs.nixlore.dev>
In-Reply-To: <77701@nixpkgs.nixlore.dev>
References: <77701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77701#issuecomment-575815974
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Alan01252 ok, I see. I suggest that we drop the `aiohttp` pinning then as this will probably quickly become too difficult to maintain as the stable and unstable branches diverge further (in the worst case we would have to pin every dependency). It would be nice to have but generally I try to avoid all overrides that are not necessary (I'd actually like to avoid the `psutil` and `jsonschema` overrides as well, but in the past I often had bad luck (bugs) when ignoring the version constraints from upstream). But at the same time I agree that this could be useful to have.

As for your use-case: If you use channels you could try something like this in your NixOS configuration (untested but looks fine - [source](https://www.reddit.com/r/NixOS/comments/50njte/install_a_package_from_unstable_while_running/)):
```nix
{ config, pkgs, ... }:
let
  unstable = import <nixos-unstable> {};
in {
  environment.systemPackages = [ unstable.packagehere ];
}
```
Or if you use a local git checkout the following should work:
```nix
{ config, pkgs, ... }:
let
  unstable = import /path/to/nixpkgs {};
in {
  environment.systemPackages = [ unstable.packagehere ]; # Or maybe unstable.pkgs.packagehere
}
```
Maybe also interesting (but most likely without the `allowUnfree = true;` example): https://nixos.wiki/wiki/Cheatsheet#Customizing_Packages

With nix-shell and nix-env this is possible as well (I can also post an example if you want).

Hope this helps.
