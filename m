From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.6.7 -> 6.7.0
Date: Wed, 11 Jul 2018 12:25:02 +0000
Message-ID: <43344.c404150412@nixpkgs.nixlore.dev>
In-Reply-To: <43344@nixpkgs.nixlore.dev>
References: <43344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43344#issuecomment-404150412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43344&attempt_id=613704bb-1976-4b97-b911-ada808b42ee6)

The following builds were skipped because they don't evaluate on aarch64-linux: frostwire-bin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
