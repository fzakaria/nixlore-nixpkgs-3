From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ghc bootstrap on non-nixos nonstd-storepath
Date: Thu, 17 May 2018 17:55:07 +0000
Message-ID: <40691.c389954167@nixpkgs.nixlore.dev>
In-Reply-To: <40691@nixpkgs.nixlore.dev>
References: <40691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40691#issuecomment-389954167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40691&attempt_id=440507ad-2f28-4b8d-807b-9a4a38a7d50a)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghc7103Binary, haskellPackages.ghc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
