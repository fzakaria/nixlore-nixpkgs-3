From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sat, 08 Sep 2018 21:40:38 +0000
Message-ID: <45925.c419674661@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-419674661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=3436228b-efb6-442f-bca6-87168aa8f3ef)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.pyslurm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
