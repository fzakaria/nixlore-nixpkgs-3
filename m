From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: 2018-02-23 -> 2018-06-09
Date: Sat, 16 Jun 2018 01:44:02 +0000
Message-ID: <42086.c397777931@nixpkgs.nixlore.dev>
In-Reply-To: <42086@nixpkgs.nixlore.dev>
References: <42086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42086#issuecomment-397777931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42086&attempt_id=bff1a8bb-2a58-4fd2-bb63-c2ce4902c770)

The following builds were skipped because they don't evaluate on x86_64-darwin: citra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
