From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc861: 8.6.1-alpha2 -> 8.6.1-beta1
Date: Sat, 11 Aug 2018 08:08:10 +0000
Message-ID: <44891.c412259506@nixpkgs.nixlore.dev>
In-Reply-To: <44891@nixpkgs.nixlore.dev>
References: <44891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44891#issuecomment-412259506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44891&attempt_id=8eee0ebf-b112-48f0-8e53-ef53055e8336)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghc861

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
