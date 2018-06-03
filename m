From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-8.4.x: bump to dhall_1_14_0
Date: Sun, 03 Jun 2018 12:41:37 +0000
Message-ID: <41334.c394159764@nixpkgs.nixlore.dev>
In-Reply-To: <41334@nixpkgs.nixlore.dev>
References: <41334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41334#issuecomment-394159764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41334&attempt_id=aed8ec73-5ad9-482e-94d6-72a36e4da6b4)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.packages.ghc843.dhall

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
