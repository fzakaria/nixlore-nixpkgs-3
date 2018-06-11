From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.4 -> 0.5.5
Date: Mon, 11 Jun 2018 01:49:23 +0000
Message-ID: <41785.c396101337@nixpkgs.nixlore.dev>
In-Reply-To: <41785@nixpkgs.nixlore.dev>
References: <41785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41785#issuecomment-396101337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41785&attempt_id=a0152858-3cbc-4f12-8fc4-ab0fc14b5ef4)

The following builds were skipped because they don't evaluate on x86_64-darwin: sequeler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
