From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate: example don't work
Date: Mon, 05 Nov 2018 17:27:28 +0000
Message-ID: <49774.c435961074@nixpkgs.nixlore.dev>
In-Reply-To: <49774@nixpkgs.nixlore.dev>
References: <49774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49774#issuecomment-435961074
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch :) It should work with `builtins.elem`

`allowUnfreePackages` sounds like a nice addition. It's obviously more limited but I guess this is what most people need/want and it would be more beginner friendly.

Also (since it's a bit related): IMO the error message is also suboptimal:

```
error: Package ‘XYZ’ in /... has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

IMO an example with `allowUnfreePackages`/`allowUnfreePredicate` would be better (vs. allowing all unfree packages, where one might not be aware that another (newly installed) package is also proprietary).
