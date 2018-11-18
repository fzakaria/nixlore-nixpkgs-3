From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.distributed: 1.24.0 -> 1.24.1
Date: Sun, 18 Nov 2018 22:15:28 +0000
Message-ID: <50621.c439730782@nixpkgs.nixlore.dev>
In-Reply-To: <50621@nixpkgs.nixlore.dev>
References: <50621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50621#issuecomment-439730782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50621&attempt_id=e50e9576-ac2c-4ae6-b3ca-7f2224afb0e3)

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.distributed

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
