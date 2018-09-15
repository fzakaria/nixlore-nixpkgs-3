From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Deedle: 1.2.0 -> 1.2.5
Date: Sat, 15 Sep 2018 14:12:07 +0000
Message-ID: <46702.c421576519@nixpkgs.nixlore.dev>
In-Reply-To: <46702@nixpkgs.nixlore.dev>
References: <46702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46702#issuecomment-421576519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46702&attempt_id=8d25031d-786e-4f7d-b889-4853dd5e2387)

The following builds were skipped because they don't evaluate on aarch64-linux: dotnetPackages.Deedle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
