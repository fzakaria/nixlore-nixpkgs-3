From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: unpin ghc (use 8.4.x) version
Date: Sat, 15 Sep 2018 17:17:39 +0000
Message-ID: <46707.c421602198@nixpkgs.nixlore.dev>
In-Reply-To: <46707@nixpkgs.nixlore.dev>
References: <46707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46707#issuecomment-421602198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46707&attempt_id=98b959aa-4048-4679-bd00-458a17b57ebe)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.hydra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
