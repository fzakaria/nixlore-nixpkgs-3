From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.bi: 2018-01-17 -> 2018-06-25
Date: Tue, 26 Jun 2018 18:18:03 +0000
Message-ID: <42621.c400413372@nixpkgs.nixlore.dev>
In-Reply-To: <42621@nixpkgs.nixlore.dev>
References: <42621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42621#issuecomment-400413372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42621&attempt_id=d26aa25a-dcf7-4934-8745-c0f72e8a1336)

The following builds were skipped because they don't evaluate on aarch64-linux: idrisPackages.bi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
