From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 16:44:38 +0000
Message-ID: <42810.c401552421@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810#issuecomment-401552421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42810&attempt_id=a58037ac-c793-4e84-a116-e3628bce1063)

The following builds were skipped because they don't evaluate on x86_64-darwin: distrobuilder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
