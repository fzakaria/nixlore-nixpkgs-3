From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHCJS: Fix GHCJS with haddock-library-1.4.3
Date: Mon, 02 Apr 2018 18:23:19 +0000
Message-ID: <37842.c378001340@nixpkgs.nixlore.dev>
In-Reply-To: <37842@nixpkgs.nixlore.dev>
References: <37842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37842#issuecomment-378001340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37842&attempt_id=3abef424-53eb-48a8-a350-301d7269b2c8)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghcjsHEAD

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
