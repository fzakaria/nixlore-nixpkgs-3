From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 18:45:50 +0000
Message-ID: <41411.c394182602@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394182602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=b1ad0a46-29cf-462b-9336-b8f5219a127a)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghcjs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
